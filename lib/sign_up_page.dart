import 'dart:io';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  // 1. Controllers
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;

  // 2. Profile Picture Variables
  File? _image;
  final String _defaultImageUrl = "https://cdn-icons-png.flaticon.com/512/3135/3135715.png";

  // Function to pick image
  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  // Function to upload image to Firebase Storage
  Future<String> _uploadImage(String uid) async {
    if (_image == null) return _defaultImageUrl;

    try {
      Reference ref = FirebaseStorage.instance.ref().child('profile_pics').child('$uid.jpg');
      UploadTask uploadTask = ref.putFile(_image!);
      TaskSnapshot snapshot = await uploadTask;
      return await snapshot.ref.getDownloadURL();
    } catch (e) {
      return _defaultImageUrl;
    }
  }

  // 3. Sign Up Logic
  Future<void> _signUp() async {
    // Basic local validation
    if (_usernameController.text.isEmpty || _emailController.text.isEmpty) {
      _showCustomSnackBar("Please fill in all fields", isError: true);
      return;
    }

    if (_passwordController.text != _confirmPasswordController.text) {
      _showCustomSnackBar("Passwords do not match!", isError: true);
      return;
    }

    setState(() => _isLoading = true);

    try {
      // 1. Create User in Auth
      UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      // 2. Upload Image
      String photoUrl = await _uploadImage(userCredential.user!.uid);

      // 3. Save to Firestore
      await FirebaseFirestore.instance.collection('users').doc(userCredential.user!.uid).set({
        'username': _usernameController.text.trim(),
        'email': _emailController.text.trim(),
        'xp': 0,               // This fixes the empty Leaderboard for new users!
        'level': 1,
        'xpRequired': 100,
        'profilePic': "",
      });

      // 4. Force Sign Out immediately so it doesn't auto-login to MainPage
      await FirebaseAuth.instance.signOut();

      if (mounted) {
        Navigator.pop(context); // Go back to Login Page
        _showCustomSnackBar("Account Created! Please Login.", isError: false);
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) {
        String errorMessage = "An error occurred. Please try again.";

        // Your specific request: Handle the "already in use" message
        if (e.code == 'email-already-in-use') {
          errorMessage = "The email address is already in use by another account";
        } else if (e.code == 'weak-password') {
          errorMessage = "The password is too weak.";
        } else if (e.code == 'invalid-email') {
          errorMessage = "The email format is invalid.";
        }

        _showCustomSnackBar(errorMessage, isError: true);
      }
    } catch (e) {
      if (mounted) {
        _showCustomSnackBar("Something went wrong. Please check your connection.", isError: true);
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // Helper function to keep snackbars tidy
  void _showCustomSnackBar(String message, {required bool isError}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.redAccent : const Color(0xFF23331D),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFBDC3B9),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 50),
          child: Column(
            children: [
              const Text('Leap Leaf', style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, fontFamily: 'Serif')),
              const Text('Knowledge in Every Leap', style: TextStyle(fontSize: 18, fontFamily: 'Serif')),
              const SizedBox(height: 30),

              // --- PROFILE PICTURE UI ---
              GestureDetector(
                onTap: _pickImage,
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 55,
                      backgroundColor: Colors.white,
                      backgroundImage: _image != null
                          ? FileImage(_image!)
                          : NetworkImage(_defaultImageUrl) as ImageProvider,
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(color: Color(0xFF23331D), shape: BoxShape.circle),
                        child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              Container(
                margin: const EdgeInsets.symmetric(horizontal: 40),
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: const Color(0xFF3E6B34),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: [
                    _buildTextField('Username', controller: _usernameController),
                    const SizedBox(height: 15),
                    _buildTextField('Email Address', controller: _emailController),
                    const SizedBox(height: 15),
                    _buildTextField(
                      'Password',
                      controller: _passwordController,
                      isPassword: true,
                      obscure: _obscurePassword,
                      onToggle: () => setState(() => _obscurePassword = !_obscurePassword),
                    ),
                    const SizedBox(height: 15),
                    _buildTextField(
                      'Confirm Password',
                      controller: _confirmPasswordController,
                      isPassword: true,
                      obscure: _obscureConfirmPassword,
                      onToggle: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
                    ),
                    const SizedBox(height: 30),

                    _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : ElevatedButton(
                      onPressed: _signUp,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF23331D),
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                      child: const Text('Create Account', style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),

                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Already have an account? ", style: TextStyle(color: Color(0xFF1B3A13))),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Text("Login", style: TextStyle(color: Color(0xFF0000EE), decoration: TextDecoration.underline)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, {required TextEditingController controller, bool isPassword = false, bool? obscure, VoidCallback? onToggle}) {
    return TextField(
      controller: controller,
      obscureText: isPassword ? (obscure ?? true) : false,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: const Color(0xFFD0D3D4),
        suffixIcon: isPassword
            ? IconButton(
          icon: Icon(obscure! ? Icons.visibility_outlined : Icons.visibility_off_outlined),
          onPressed: onToggle,
          color: Colors.black54,
        )
            : null,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
      ),
    );
  }
}