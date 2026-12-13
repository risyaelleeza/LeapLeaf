import 'package:flutter/material.dart';

class GrowthAnimator extends StatefulWidget {
  final String plantType; // Receives "Golden Barrel", "Succulent", etc.
  final int targetStage;   // Current tracking stage (1 to 10)

  const GrowthAnimator({
    super.key,
    required this.plantType,
    required this.targetStage,
  });

  @override
  State<GrowthAnimator> createState() => _GrowthAnimatorState();
}

class _GrowthAnimatorState extends State<GrowthAnimator> with TickerProviderStateMixin {
  late AnimationController _breathingController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // 1. IDLE BREATHING ANIMATION (Makes the plant feel alive)
    _breathingController = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    )..repeat(reverse: true); // Loops back and forth smoothly

    _scaleAnimation = Tween<double>(begin: 0.96, end: 1.04).animate(
      CurveTween(curve: Curves.easeInOutSine).animate(_breathingController),
    );
  }

  @override
  void dispose() {
    _breathingController.dispose();
    super.dispose();
  }

  Widget _buildTargetImage(String cleanType, int stage) {
    // If the type accidentally came in as a generic category string like "cacti",
    // we can use a safe fallback or let the existing split layout handle it.
    final String pathWithSpaces = 'assets/images/garden $cleanType $stage.png';
    final String pathWithJpg = 'assets/images/garden $cleanType $stage.jpg';
    final String pathWithUnderscores = 'assets/images/garden_${cleanType.replaceAll(' ', '_')}_$stage.png';

    return Image.asset(
      pathWithSpaces,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return Image.asset(
          pathWithJpg,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return Image.asset(
              pathWithUnderscores,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                // Smart fallback: If cleanType is "cacti", this split won't work,
                // but since your main page passes the plant NAME, it will look up "garden golden barrel x.png" perfectly!
                return Image.asset(
                  'assets/images/garden ${cleanType.split(' ').last} $stage.png',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.broken_image, color: Colors.white60, size: 40),
                          const SizedBox(height: 4),
                          Text("Stage $stage missing", style: const TextStyle(color: Colors.white60, fontSize: 10)),
                        ],
                      ),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final String cleanType = widget.plantType.trim().toLowerCase();

    // 2. COMBINING EFFECTS
    return ScaleTransition(
      scale: _scaleAnimation, // Applies the organic idle breathing pulse
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 800), // Cross-fade duration speed
        switchInCurve: Curves.easeInCubic,
        switchOutCurve: Curves.easeOutCubic,
        // Customizes the transition layout to use a smooth opacity cross-fade blending layer
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.85, end: 1.0).animate(animation),
              child: child,
            ),
          );
        },
        // Unique key tells AnimatedSwitcher that the stage shifted, triggering the animation loop
        child: Container(
          key: ValueKey<String>('$cleanType-${widget.targetStage}'),
          child: _buildTargetImage(cleanType, widget.targetStage),
        ),
      ),
    );
  }
}