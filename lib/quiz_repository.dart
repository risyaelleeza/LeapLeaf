// lib/quiz_repository.dart

class QuizRepository {
  // --- SEGMENTED ASSESSMENT DATA MATRIX ---
  static final Map<String, Map<String, List<Map<String, dynamic>>>> tieredQuizBank = {

    "Cacti": {
      "beginner": [
        {
          "question": "What is the 'Golden Rule' when it comes to keeping your desert cactus healthy?",
          "options": ["More is better: water it daily", "Less is More: only water when soil is bone-dry", "Never water it at all", "Mist the stems every afternoon"],
          "answer": 1
        },
        {
          "question": "Why is Terra Cotta considered the ideal container material for a desert cactus home?",
          "options": ["It acts like a heating blanket", "It traps water inside forever", "It 'breathes,' helping excess moisture evaporate away", "It turns the soil green"],
          "answer": 2
        },
        {
          "question": "What dangerous condition happens if a cactus is left sitting in heavy, clogged soil?",
          "options": ["It gets 'wet feet' which can rot the roots", "It grows giant leaves", "It runs out of oxygen immediately", "It changes into a tropical climber"],
          "answer": 0
        },
        {
          "question": "Where is a sun-seeking cactus's favorite indoor spot to recharge its energy?",
          "options": ["A dark bathroom counter", "Under a kitchen sink", "A south-facing windowsill", "An enclosed closet corner"],
          "answer": 2
        },
        {
          "question": "Unlike tropical plants, what type of atmosphere does a desert cactus prefer?",
          "options": ["Steamy and thick mist", "Crisp, dry air with low humidity", "Freezing and windy weather", "Stagnant, wet air currents"],
          "answer": 1
        },
        {
          "question": "Inside a tiny cactus seed casing is a blueprint for survival that can last for how long?",
          "options": ["Only a few days", "Exactly two weeks", "Around one summer season", "For decades"],
          "answer": 3
        },
        {
          "question": "What type of soil foundation mimics the natural desert floor to keep roots safe?",
          "options": ["Heavy, thick clay", "Gritty, loose, and well-draining soil", "Pure wet peat moss", "Muddy wetland dirt"],
          "answer": 1
        },
        {
          "question": "What should you do with a spray bottle when caring for your indoor desert cactus?",
          "options": ["Do not use it; cacti do not want to be misted", "Spray the spines every single morning", "Drench the pot with mist hourly", "Fill the room air with heavy steam"],
          "answer": 0
        },
        {
          "question": "What critical feature must you always look for when choosing a pot container?",
          "options": ["Bright neon paints", "A completely sealed glass base", "An extra tall lid attachment", "Built-in drainage holes"],
          "answer": 3
        },
        {
          "question": "What type of lighting acts as the essential fuel of life for a desert cactus?",
          "options": ["Bright, direct light", "Dim, indirect fluorescent bulb shade", "Total pitch-black darkness", "Filtered green greenhouse shadow"],
          "answer": 0
        },
        {
          "question": "To start from scratch, what does a resilient cactus seed need to activate its survival blueprint?",
          "options": ["Heavy chemical fertilizer infusions", "The perfect environment", "Constant boiling water levels", "Immediate deep shade cover"],
          "answer": 1
        },
        {
          "question": "When checking your cactus soil moisture status before watering, what should it feel like?",
          "options": ["Slightly damp and cool", "Thick and muddy", "Bone-dry to the touch", "Drenched and spongy"],
          "answer": 2
        }
      ],

      "intermediate": [
        {
          "question": "What can happen if you move a cactus directly from a dark shop into intense, direct sunlight without acclimatization?",
          "options": ["It will rapidly sprout new branching pups", "It will develop unsightly, permanent sunburn scars", "It will immediately shrink to half its normal size", "It transitions directly into winter dormancy"],
          "answer": 1
        },
        {
          "question": "When watering a desert cactus, where exactly should you pour the water?",
          "options": ["Directly over the top center 'neck' of the body", "Only along the outer edges of the soil mix", "Directly into a tray underneath the pot to sit forever", "Over the spine layers using a heavy misting shower"],
          "answer": 1
        },
        {
          "question": "Under what specific environmental conditions should you give a cactus a small treat of fertilizer?",
          "options": ["Once a month when the indoor air is warm and sunny", "Every single week during dark, rainy weather periods", "Only when the room is cold, humid, and air-conditioned", "When the plant shows deep, soft brown structural spots"],
          "answer": 0
        },
        {
          "question": "Why shouldn't you use a wet cloth to clean household dust off a cactus?",
          "options": ["The friction will permanently blunt its sharp protective spines", "The trapped moisture within its spines can easily rot its skin", "It causes the soil foundation to lose its nutrients", "It strips away its synthetic growth hormones instantly"],
          "answer": 1
        },
        {
          "question": "According to cactus 'body language,' what does it mean when a specimen begins stretching tall and thin?",
          "options": ["The root environment has completely run out of pot space", "The soil is oversaturated and suffocating the roots", "The plant is absolutely starving for more light", "It is entering its standard seasonal flowering phase"],
          "answer": 2
        },
        {
          "question": "What is the proper tool and method to clear dust blockages off a cactus's skin pores?",
          "options": ["A sharp steel razor scrap", "A heavy spray of warm soapy water", "A chemical household leaf shiner fluid", "A dry paintbrush or a simple puff of air"],
          "answer": 3
        },
        {
          "question": "When pruning a diseased spot or moving a baby 'pup,' what must you ensure about your blade?",
          "options": ["It is thoroughly sterilized to prevent infected needle-like spread", "It has a rough, serrated wooden grip attachment", "It is heated to boiling temperatures right before contact", "It is coated in liquid fertilizer compound"],
          "answer": 0
        },
        {
          "question": "What clever handling technique helps protect both your hands and the plant's spines during a repotting session?",
          "options": ["Submerging the entire container under a bucket of water", "Wrapping the cactus body in layers of folded newspaper", "Coating the sharp spines in thick vegetable oil first", "Holding the plant strictly by its fine bottom root hairs"],
          "answer": 1
        },
        {
          "question": "How long should you always wait after repotting a cactus before applying any water?",
          "options": ["Do not wait; water it deeply the exact same second", "Exactly 24 hours to let the potting medium settle down", "One full week to let any damaged roots heal up safely", "Three entire weeks until the top layers turn chalky white"],
          "answer": 2
        },
        {
          "question": "What does a soft, turning-brown body texture indicate about a cactus's health?",
          "options": ["It is receiving a healthy amount of high-intensity noon light", "The specimen has been watered far too much", "The environmental humidity is way too low for its pores", "It needs an immediate, heavy dosage of nitrogen fertilizer"],
          "answer": 1
        },
        {
          "question": "How often does a typical slow-growing desert cactus actually require a new pot container home?",
          "options": ["Every 2-3 months as it expands rapidly", "Only once every 2-3 years", "Every single time a new branching pup emerges", "Never; a cactus must stay in its original seed home forever"],
          "answer": 1
        },
        {
          "question": "Why shouldn't you try to prune or give a 'haircut' to a standard round cactus?",
          "options": ["It will instantly spray toxic, sticky sap everywhere", "Its inner core will dry out and shatter within minutes", "You should not trim a cactus unless it is a branching type", "Pruning causes the spine systems to turn back into soft green leaves"],
          "answer": 2
        }
      ],

      "advanced": [
        {
          "question": "What structural danger occurs if you move a desert cactus into a container pot that is too large?",
          "options": ["The root network will split and grow horizontal aerial runners", "The extra soil stays wet too long, making the roots unhappy", "The plant breaks its apical dominance and stops absorbing nutrients", "The outer epidermal layer bleaches and drops all protective spines"],
          "answer": 1
        },
        {
          "question": "Besides using folded newspaper layers, what mechanical tool option is recommended to handle a cactus safely during a repot?",
          "options": ["Heavy steel gardening tongs", "Standard plastic kitchen spatulas", "Thick rubber-coated wire lassos", "Soft nylon fabric sheets"],
          "answer": 0
        },
        {
          "question": "What will happen if you plant a fresh cactus cutting or pup offset into a soil mix immediately after popping it off?",
          "options": ["It will form fresh root hairs within 48 hours", "It will stay healthy but refuse to ever produce flowers", "If the wound is wet when it touches soil, it will rot", "The cutting will rapidly lose all its internal chlorophyll"],
          "answer": 2
        },
        {
          "question": "What is the proper method for handling a removed cactus pup offset before exposing it to a planting medium?",
          "options": ["Submerge the wet wound under clear distilled water for one week", "Let the wound dry for a few days until it develops a hard callus", "Bury the fresh cutting deep into highly fertilized wet clay mats", "Coat the wet separation zone with liquid wax to seal it instantly"],
          "answer": 1
        },
        {
          "question": "Once a cactus pup has formed a dry scab or callus, how should it be placed to encourage self-root growth?",
          "options": ["Submerged completely upside down inside gravel layers", "Just rest it on top of dry soil without any water", "Planted deep inside a mud mixture and saturated daily", "Suspended in mid-air over a steaming humid tray"],
          "answer": 1
        },
        {
          "question": "What physiological change occurs to a desert cactus during its seasonal winter adaptation stage?",
          "options": ["It enters a dormancy period where it stops growing and drinking", "It increases its internal respiration rate to generate metabolic heat", "It opens its stomata constantly during the day to absorb maximum light", "It sheds its oldest root tissues to conserve cellular moisture"],
          "answer": 0
        },
        {
          "question": "What is the primary maintenance rule for managing a cactus during its 'winter nap' period?",
          "options": ["Keep it in a steaming hot room and mist it every afternoon", "Keep it in a cool spot and completely withhold water", "Apply heavy doses of liquid nitrogen fertilizer every two weeks", "Move it into a pitch-black closet and drench the soil base weekly"],
          "answer": 1
        },
        {
          "question": "Why is a strict winter rest period with seemingly zero care actually crucial for an advanced cactus specimen?",
          "options": ["It allows the plant to shed old outer spine layers safely", "It triggers the rapid development of underground tuber structures", "It is exactly what the plant needs to produce beautiful flowers in spring", "It forces the root matrix to expand fifty percent larger"],
          "answer": 2
        },
        {
          "question": "What type of growing medium should always be prioritized during an advanced cactus repotting routine?",
          "options": ["A dense clay foundation mixed with organic compost elements", "A dedicated cactus mix featuring lots of sand and grit", "A clean hydroponic coco coir mat devoid of minerals", "A heavy peat moss base that retains moisture for weeks"],
          "answer": 1
        },
        {
          "question": "How do a cactus pup cutting's roots naturally react a few weeks after being placed on dry soil layers?",
          "options": ["They grow downwards into the dry medium to find moisture on their own", "They sprout upwards into the open air to capture humidity patterns", "They refuse to emerge unless chemical rooting hormones are applied daily", "They wrap around the outer skin of the cutting to form a protective shield"],
          "answer": 0
        },
        {
          "question": "If you accidentally disturb a resting cactus with water and high heat during December or January, what is the risk?",
          "options": ["The plant will enter a permanent, irreversible hibernation cycle", "It disrupts its natural seasonal adaptation and can ruin its spring blooming potential", "The specimen will immediately shed all its lateral branching offsets", "Its internal cell walls will solidify and shatter from turgor pressure"],
          "answer": 1
        },
        {
          "question": "What does a successful callus on a separated cactus offset look like before it is ready for dry soil resting?",
          "options": ["A wet, sticky green sap layer covering the base", "A soft, dark brown mushy zone across the separation point", "A dry, firm scab that completely seals the raw inner tissue", "A network of fine, white fuzzy fungal mycelium threads"],
          "answer": 2
        }
      ]
    },

    "Succulent": {
      "beginner": [
        {
          "question": "What is the function of a succulent's thick, plump leaf structures?",
          "options": ["To capture airborne insects for nutrients", "They act as reservoirs designed to store water through long droughts", "To shield the plant's stem from cold night winds", "They produce extra oxygen gas during dark hours"],
          "answer": 1
        },
        {
          "question": "What is the key rule of the 'Soak and Dry' watering method for succulents?",
          "options": ["Keep the potting medium constantly damp like a swamp", "Drench the soil thoroughly, then wait until it is 100% dry before watering again", "Apply exactly three drops of water directly over the plant head daily", "Mist the leaf surfaces heavily every single morning"],
          "answer": 1
        },
        {
          "question": "Why should you avoid using standard, regular potting soil for your succulents?",
          "options": ["It lacks enough clay to hold water long term", "It triggers the plant to shed all its colorful pigments", "It causes a dangerous 'sponge effect' that stays wet too long", "It packs tightly and stops the roots from spreading outward"],
          "answer": 2
        },
        {
          "question": "What kind of soil mix do succulent roots need to breathe comfortably and dry out quickly?",
          "options": ["A porous, mineral-heavy soil mix", "A dense, rich organic compost layer", "A heavy, tight river mud base", "A fine beach sand foundation without any nutrients"],
          "answer": 0
        },
        {
          "question": "Which materials make for the best 'breathable' pot container choices to prevent root rot?",
          "options": ["Sealed glass containers", "Thick decorative metals", "Ceramic and Terra Cotta", "Clear flexible plastics"],
          "answer": 2
        },
        {
          "question": "What can happen to a succulent if it is exposed to harsh, scorching noon-day sun?",
          "options": ["Its leaves will swell up with extra fluid", "The extreme light can easily scorch the plant", "It turns completely dark green within minutes", "It breaks into multiple root systems automatically"],
          "answer": 1
        },
        {
          "question": "How can you safely encourage your succulent to bring out those beautiful, vibrant 'stress colors'?",
          "options": ["Give it 6 hours of bright, indirect morning sun", "Withhold water entirely for six straight months", "Place it in a pitch-black room for a week", "Apply heavy amounts of chemical leaf shining spray"],
          "answer": 0
        },
        {
          "question": "What danger arises if water is left sitting directly on top of succulent leaves?",
          "options": ["The leaves will grow extra sharp thorns", "It can cause unsightly fungal spots to form", "The root system will instantly freeze over", "It triggers the leaves to turn paper-thin and dry"],
          "answer": 1
        },
        {
          "question": "What type of atmospheric air do succulents thrive in indoors?",
          "options": ["Thick, steamy greenhouse humidity", "Freezing cold, windy draft currents", "The same dry, breezy air that humans find comfortable in a study room", "Stagnant, moist air with zero movement"],
          "answer": 2
        },
        {
          "question": "When utilizing a bottom soak setup, how does the succulent receive its hydration?",
          "options": ["It absorbs moisture through ambient leaf pores", "The plant actively drinks from the bottom of the pot", "It relies on steam rising from the drainage tray", "The water is applied over its neck using a fine brush"],
          "answer": 1
        },
        {
          "question": "Why does a breathable pot help keep your indoor succulent alive?",
          "options": ["It insulates the soil against temperature shifts", "It allows synthetic fertilizers to absorb much faster", "It pulls excess moisture away from the soil, preventing root rot", "It blocks out ambient household light from reaching the roots"],
          "answer": 2
        },
        {
          "question": "What should the soil moisture status bar read before you even consider watering your succulent again?",
          "options": ["Slightly damp to the touch", "Drenched and pooling at the top", "100% dry throughout the mix", "Spongy and cool to the touch"],
          "answer": 2
        }
      ],
      "intermediate": [
        {
          "question": "When introducing a succulent from a dark store environment to bright sunlight, how long should the acclimatization process take?",
          "options": ["Exactly 24 hours", "A minimum of three weeks", "Slowly over the course of a week", "No time at all; move it directly"],
          "answer": 2
        },
        {
          "question": "What happens if you throw a shade-adjusted succulent directly into intense midday sun without warning?",
          "options": ["It will develop permanent 'sunburn' scars", "It will automatically drop its root system", "Its leaves will immediately double their water storage", "It will change its NPK consumption rate"],
          "answer": 0
        },
        {
          "question": "Your succulent acts like a 'Banker' with water. What is the proper strategy to respect its vault?",
          "options": ["Add a few continuous drops of water every afternoon", "Keep the soil heavily flooded to maximize the bank size", "Water only when you notice the top leaves shedding farina", "Drench the soil completely, then do not water again until the vault is 100% empty"],
          "answer": 3
        },
        {
          "question": "What type of food quality does an intermediate succulent prefer during its active growing months?",
          "options": ["Full-strength high-nitrogen chemical crystals", "A half-strength balanced fertilizer to make leaves plump", "Pure organic compost packed tightly to retain moisture", "Liquid fish emulsion applied every three days"],
          "answer": 1
        },
        {
          "question": "What is the primary rule for feeding your succulent drops when winter arrives?",
          "options": ["Double the dosage to protect it from cold air drafts", "Apply fertilizer exclusively at midnight to assist cell division", "Skip the food entirely because the plant is resting", "Switch to an asymmetric, mineral-heavy sand feed"],
          "answer": 2
        },
        {
          "question": "As a succulent grows new leaves at the top, why should you gently pluck away the old, crispy bottom bits?",
          "options": ["To prevent bugs from trying to hide inside them", "To force the remaining leaves to turn purple or pink", "To allow the root environment to receive direct room light", "To stop the plant from expanding its stem structure"],
          "answer": 0
        },
        {
          "question": "What is the purpose of the 'farina' (the white powder found on succulent leaves)?",
          "options": ["It traps ambient moisture from high humidity environments", "It is an accumulation of toxic salt minerals being expelled", "It acts as a sticky trap to deter crawling insect pests", "It serves as the plant's natural, protective sunscreen"],
          "answer": 3
        },
        {
          "question": "When you perform a leaf check, what does a soft, wrinkled texture tell you about your succulent?",
          "options": ["The plant is being exposed to too much direct morning sun", "Its water bank is completely empty and it needs to be fed", "The soil mix contains far too much perlite and pumice", "It has successfully completed its seasonal winter nap rest"],
          "answer": 1
        },
        {
          "question": "If a succulent's leaves check out as yellow and mushy, what emergency troubleshooting action is required?",
          "options": ["Move it immediately into a dark room and mist it heavily", "Add a double dose of half-strength balanced fertilizer drops", "Stop watering immediately and check its roots for rot", "Gently wipe away all epicuticular wax from its skin surface"],
          "answer": 2
        },
        {
          "question": "If your succulent becomes too tall and 'leggy' from searching for light, how can you clone it?",
          "options": ["Behead the top structural portion and replant it", "Bury the entire elongated stem deep under muddy clay mix", "Prune away all its root systems using an uncleaned blade", "Keep it in total darkness for two weeks to shrink the stem"],
          "answer": 0
        },
        {
          "question": "When utilizing a single healthy leaf for propagation, what steps must you follow before laying it on soil?",
          "options": ["Submerge the leaf separation point in wet sand for 5 days", "Boil the leaf tip to eliminate ambient fungal spores", "Wipe the leaf surface with a damp cloth to clear out farina", "Let the separation end dry for two days to form a callus"],
          "answer": 3
        },
        {
          "question": "When repotting a root-bound succulent, how should you select its new container and monitor its drainage?",
          "options": ["Choose a pot three sizes larger and ensure soil dries in 7 days", "Move it to a pot only one size larger, ensuring soil doesn't stay wet over 3 days", "Pick a sealed decorative glass home that traps perlite moisture", "Use a metal pot container and wait two full weeks to observe dampness"],
          "answer": 1
        }
      ],
      "advanced": [
        {
          "question": "What visual signal tells you a succulent has outgrown its current home and needs a 'bigger closet'?",
          "options": ["Its oldest bottom leaves turn solid purple overnight", "The main rosette stem cracks and bleeds white sap", "Its roots start circling the bottom or coming out of the holes", "The entire plant stops absorbing direct light fields"],
          "answer": 2
        },
        {
          "question": "What is the primary danger of moving a succulent into a pot that is too large?",
          "options": ["The extra soil holds too much water, which succulents hate", "The root network will completely dry out within 24 hours", "The plant breaks its cell walls trying to fill the open space", "It triggers the epicuticular wax to drop off instantly"],
          "answer": 0
        },
        {
          "question": "What benefit does fresh, gritty soil provide to a newly repotted advanced succulent?",
          "options": ["It insulates the stem against seasonal temperature drops", "It gives the sensitive roots the air they need to grow strong", "It completely stops the plant from entering winter dormancy", "It forces the rosette to double its leaf thickness immediately"],
          "answer": 1
        },
        {
          "question": "If a leaf accidentally falls off, what is the first step to successful cloning?",
          "options": ["Submerge the raw tip underwater for a full week", "Bury it deep inside tightly packed wet clay", "Let the end dry for two days until it scabs over (callus)", "Coat the separation zone in synthetic fertilizer oil"],
          "answer": 2
        },
        {
          "question": "After laying a callused leaf on dry soil, what specific structural features begin sprouting in a few weeks?",
          "options": ["Thick woody runners and a central green vine anchor", "A sharp protective thorn cluster and deep taproots", "Long aerial tendrils designed to capture room humidity", "Hair-thin roots and a tiny version of the plant from the tip"],
          "answer": 3
        },
        {
          "question": "What distinct color profile does the new miniature clone rosette typically show as it emerges from the leaf tip?",
          "options": ["A tiny pink rosette", "A solid dark purple bud", "A transparent white shoot", "A neon yellow stem patch"],
          "answer": 0
        },
        {
          "question": "What happens to a succulent's growth behavior during its seasonal winter rest phase?",
          "options": ["It redirects all metabolic energy into shifting its color spectrum", "The plant stops growing and doesn't drink almost anything", "It rapidly opens its leaf pores to capture winter humidity", "It sheds its entire root structure to shield the top rosette"],
          "answer": 1
        },
        {
          "question": "What dangerous root condition can occur if you water a resting succulent normally during the cool winter months?",
          "options": ["The roots will get 'cold feet' and might rot", "The root cells will freeze solid and shatter from water weight", "The root hairs will reverse direction and push out of the soil", "The root environment will release high levels of toxic ammonia"],
          "answer": 0
        },
        {
          "question": "According to the advanced winter care guidelines, when is the ONLY time you should water a resting succulent?",
          "options": ["When the winter afternoon sun feels hot against the glass pane", "If the soil has been bone-dry for exactly forty-eight hours", "Only if the leaves look very thin and wrinkled", "When the base of the main rosette shows small white root lets"],
          "answer": 2
        },
        {
          "question": "What atmospheric change occurs indoors during winter that demands you let the succulent sleep undisturbed?",
          "options": ["The relative humidity drops below zero percent", "The room temperature constantly fluctuates by thirty degrees", "The household air currents turn stagnant and thick", "The presence of dimmer winter light cuts down its energy processing"],
          "answer": 3
        },
        {
          "question": "When repotting a succulent that has outgrown its home, how much larger should the new container pot be?",
          "options": ["At least three sizes larger to plan for long term extension", "Only go one size larger to avoid drowning the root zone", "A minimum of double the depth of the original container base", "Keep the same size but remove half the existing root mass"],
          "answer": 1
        },
        {
          "question": "What character trait does your app's advanced lesson explicitly state is required for successful leaf cloning propagation?",
          "options": ["Chemical optimization using synthetic rooting solutions", "Frequent manual moving of the leaf across the tray mix", "Patience, as a tiny version will take a few weeks to grow", "Constant misting to keep the callused wound wet"],
          "answer": 3
        }
      ],
    },



    "Climbers": {
      "beginner": [
        {
          "question": "Unlike desert dwellers, what is the natural built-in mission for tropical climbing plants?",
          "options": ["To spread deep taproots into sand dunes", "To find a tree and head for the forest canopy", "To store water inside thick fleshy trunks", "To grow horizontal root mats across open rocks"],
          "answer": 1
        },
        {
          "question": "What structural feature on a climber's stem represents a potential new leaf or a sturdy anchor?",
          "options": ["The tip of a spine", "An epicuticular wax layer", "Every single node", "The underground rhizome vault"],
          "answer": 2
        },
        {
          "question": "What is the name of the rich, airy soil substrate blend that tropical climbers absolutely love?",
          "options": ["Desert Sand Mix", "Heavy Wetland Clay Mat", "Pure Alkaline Silt", "Aroid Mix"],
          "answer": 3
        },
        {
          "question": "What natural environment does a chunky blend of bark, moss, and soil mimic for a climber's roots?",
          "options": ["The decaying leaves of the rainforest floor", "The dry, gritty surface of a desert floor", "A stagnant, underwater riverbed", "An open, wind-swept alpine cliffside"],
          "answer": 0
        },
        {
          "question": "How does providing a support pillar like a moss pole affect a climbing plant's leaves?",
          "options": ["It causes the leaves to turn purple immediately", "It strips away their natural sunscreen powder", "As they climb, their leaves grow larger and more mature", "It forces the leaves to become paper-thin and drop off"],
          "answer": 2
        },
        {
          "question": "What type of foliage growth should you expect if a climber is left trailing with no structural support?",
          "options": ["Small, trailing leaves", "Thick, plump water reservoirs", "Giant, split fenestrations", "Dormant woody pads"],
          "answer": 0
        },
        {
          "question": "In the wild, climbers live under giant trees. What type of light energy do they crave indoors?",
          "options": ["Harsh, direct midday noon sun", "Total pitch-black darkness", "Bright, indirect light filtered and not fried", "Dim fluorescent basement shade"],
          "answer": 2
        },
        {
          "question": "Why do tropical climbers require a 'Jungle Vibe' atmosphere with high humidity?",
          "options": ["To protect their roots from freezing solid", "Because these plants can drink through their leaves", "To encourage their stem nodes to turn into sharp thorns", "To stop them from growing towards the window glass"],
          "answer": 1
        },
        {
          "question": "What visual warning sign indicates that your climbing plant is suffering from low humidity?",
          "options": ["The leaf edges turn brown and crispy", "The stem starts stretching tall and thin", "The roots begin circling the bottom holes", "The white farina powder vanishes completely"],
          "answer": 0
        },
        {
          "question": "What is the sacred rule for maintaining a consistent drink schedule for tropical climbers?",
          "options": ["Flood the container until it forms a muddy puddle daily", "Let the entire pot go bone-dry for at least a week", "Mist the soil surface with three drops of water hourly", "Keep it steady and never let them go completely bone-dry"],
          "answer": 3
        },
        {
          "question": "When checking the top inch of soil before watering a climber, what ideal texture are you feeling for?",
          "options": ["A hard, cracked clay tile", "A wrung-out sponge", "A bone-dry, dusty sand layer", "A drenched, fluid-filled water tank"],
          "answer": 1
        },
        {
          "question": "Which household helper items can you place near your climber to maintain its essential leaf hydration?",
          "options": ["A high-powered heating lamp pad", "An air-conditioning unit vent blowing directly", "A dry paintbrush tool to clear pores", "Regular misting or a pebble tray nearby"],
          "answer": 3
        }
      ],
      "intermediate": [
        {
          "question": "When a new climbing traveler plant arrives at your home, how long should you keep it in a stable, humid spot to recover from 'jet lag'?",
          "options": ["Exactly 24 hours", "For 2 weeks", "At least two months", "Only until the top soil dries out"],
          "answer": 1
        },
        {
          "question": "Why should you avoid placing a newly arrived tropical climber near breezy fans or AC vents?",
          "options": ["The sudden change in air moisture can make leaves go into shock and drop", "The strong wind will break the main climbing stem nodes", "It causes the roots to grow upwards out of the container holes", "It triggers the instant development of mature leaf fenestrations"],
          "answer": 0
        },
        {
          "question": "How should you perform a routine 'Finger Test' moisture check on a fast-growing climber?",
          "options": ["Press firmly against the bottom drainage holes to check for mud", "Gently squeeze the highest leaf tip to measure turgor pressure", "Check if the top 1–2 inches of soil feel dry before giving a good drink", "Dip your finger into the liquid fertilizer bottle to measure concentration"],
          "answer": 2
        },
        {
          "question": "What structural issue happens to a climber's underground system if the soil stays like 'mud' for too long?",
          "options": ["The roots will expand fifty percent larger to absorb excess air", "The root cells switch to high-intensity sugar production", "The roots will suffocate from a lack of oxygen", "The plant will automatically branch out from its base nodes"],
          "answer": 2
        },
        {
          "question": "How often should you feed your climber with a balanced, diluted liquid fertilizer during its active growing months?",
          "options": ["Every single morning with a heavy watering can shower", "Exactly once a month during rainy weather days", "Every 14 days to satisfy its big appetite for climbing", "Only when you notice its bottom leaves turning yellow and limp"],
          "answer": 2
        },
        {
          "question": "When winter or cooler months arrive, what maintenance change should you make to your climber's feeding schedule?",
          "options": ["Stop the food entirely because the plant stops growing", "Double the liquid fertilizer dosage to protect it from air shock", "Switch to an asymmetric, mineral-heavy grit powder feed", "Apply nutrients exclusively at midnight to assist cell division"],
          "answer": 0
        },
        {
          "question": "Your climbing plant's leaves are its solar panels. How does a layer of household dust affect them?",
          "options": ["Dust insulates the epidermal cells against low humidity drops", "Dust acts like an infected needle, spreading fungal spots", "Dust blocks out pests from hiding on the leaf surface", "Dust dims their ability to eat light properly"],
          "answer": 3
        },
        {
          "question": "What is the proper method and frequency for grooming your climber's leaf solar panels?",
          "options": ["Wipe the leaves once a month with a soft damp cloth", "Scrub the leaf surfaces weekly using a rough steel razor brush", "Apply synthetic leaf shiner oil every single afternoon", "Submerge the entire foliage canopy underwater for 24 hours"],
          "answer": 0
        },
        {
          "question": "According to your app's troubleshooting guide, what color message tells you a climber's roots are too wet?",
          "options": ["The leaves turn a translucent white color", "The leaf blades display bright red spots", "The presence of solid, dark purple patches", "Yellow leaves usually mean you need to slow down the watering"],
          "answer": 3
        },
        {
          "question": "If your climber exhibits crispy brown leaf edges, what environmental asset does it need to breathe properly?",
          "options": ["A dark, windowless closet corner away from sunlight", "An active heating lamp pad set to high temperatures", "A humidifier or a pebble tray to counter dry air", "Immediate heavy pruning of its terminal growing tips"],
          "answer": 2
        },
        {
          "question": "If your climbing plant gets too long and 'stringy,' what does sniping the ends accomplish?",
          "options": ["It tricks the plant into skipping its winter rest phase completely", "It breaks apical dominance and encourages it to grow bushier from the base", "It forces the root network to enter a permanent hibernation state", "It stops the nodes from producing any future aerial anchors"],
          "answer": 1
        },
        {
          "question": "When a climber's roots circle the bottom, you must move it one size up and upgrade its support ladder. Why?",
          "options": ["A larger pot allows the soil to stay wet for a month stretch", "The higher and sturdier the pole, the larger and more 'iconic' its leaves become", "It prevents crawling insect pests from detecting the lower nodes", "To encourage the stem to shed its oldest root hairs safely"],
          "answer": 1
        }
      ],
      "advanced": [
        {
          "question": "What structural condition must be met for a climber's new leaves to grow much larger and develop beautiful holes (fenestrations)?",
          "options": ["The soil mix must contain at least fifty percent heavy organic clay mats", "The plant must feel secure and be able to 'grip' a taller, sturdy moss pole support", "The lowest stem sections must be heavily pruned right before the winter season", "The epicuticular wax layer must be polished away using synthetic oils monthly"],
          "answer": 1
        },
        {
          "question": "What is the correct treatment method for a tropical climber's long, trailing aerial roots?",
          "options": ["Don't cut them! Tuck them into the soil or gently toward the moss pole", "Snip them off immediately at the stem base using a hot sterilized razor tool", "Allow them to hang freely over the sides to absorb high levels of room dust", "Submerge them inside a secondary glass vase container filled with liquid fertilizer"],
          "answer": 0
        },
        {
          "question": "What dual physiological functions do a climbing plant's aerial roots perform?",
          "options": ["They produce extra chlorophyll and shield lower nodes from ambient drafts", "They release seasonal chemical compounds to deter crawling insect pests", "They help the plant 'breathe' and successfully climb up structural supports", "They reverse direction to pull moisture from the bottom drainage holes"],
          "answer": 2
        },
        {
          "question": "When taking a stem cutting to make a new version of the plant, what specific target area must be included?",
          "options": ["The tip of an individual mature leaf blade", "A section of an aerial root devoid of nodes", "The exact midpoint of a long, smooth internode space", "A node (the little brown bump where the leaf meets the stem)"],
          "answer": 3
        },
        {
          "question": "Why is the little brown bump or node considered the most critical part of a stem cutting?",
          "options": ["It is the only place roots can grow from during water propagation", "It acts as a physical shield to protect the plant from high room humidity", "It stores the entirety of the plant's internal water reservoir reserves", "It releases toxic alkaloids to keep mold away from raw open wounds"],
          "answer": 0
        },
        {
          "question": "When propagating a climber cutting in water, at what root length is it officially ready for its own pot container?",
          "options": ["As soon as fine white fuzzy hairs appear across the callus point", "Once the emerging root system reaches exactly 2 inches long", "When the root structures expand to match the total height of the original cutting", "After a minimum of twelve straight weeks of submersion in the glass vase"],
          "answer": 1
        },
        {
          "question": "Why do a climber's leaf 'solar panels' require meticulous cleaning when the seasons change?",
          "options": ["To trigger the basal nodes to split into lateral trailing runners", "To prevent the natural sunscreen powder from flaking onto household surfaces", "When light gets weaker, the plant needs every bit of sun, and dust blocks it from eating light", "To force the existing fenestrations to close up before winter dormancy arrives"],
          "answer": 2
        },
        {
          "question": "What environmental factor demands you provide extra misting or a humidifier puffing mist for your climber's tropical soul?",
          "options": ["When the room experiences high ambient temperatures and wind currents from a fan", "If the air gets dry from indoor heaters or aggressive air conditioning systems", "When the soil moisture status bar drops down below twenty percent capacity", "If you notice a tiny pink rosette sprouting directly out of an active node point"],
          "answer": 1
        },
        {
          "question": "When executing advanced maintenance tasks on an active climber, what proper methodology should be followed during the repotting stage?",
          "options": ["Trim away half the root system and move it into a pot three sizes larger", "Keep the existing support pole and place the base inside a heavy clay foundation", "Move it to a bigger pot, give it a taller moss pole, and gently tuck aerial roots toward it", "Bury the main stem nodes five inches deep under fine sand layers to anchor it down"],
          "answer": 2
        },
        {
          "question": "If you observe a stem cutting starting to turn mushy and dark in your water propagation station, what went wrong?",
          "options": ["The glass jar setup was placed too close to a north-facing window sill", "The cutting was taken strictly from a section that lacked a vital brown bump node zone", "The ambient humidity levels within the propagation zone dropped to zero percent", "You failed to apply synthetic leaf shiner chemicals to the upper leaf blades"],
          "answer": 1
        },
        {
          "question": "What physical feature can you see when zooming in on a climber stem node right where the leaf branch meets it?",
          "options": ["A smooth, transparent wax pane structure", "A microscopic cluster of sharp defensive spines", "A distinct brown bump measuring roughly 1cm across", "A network of fine, yellow non-vascular root mats"],
          "answer": 2
        },
        {
          "question": "How should you clean a climber's large leaves to ensure they absorb maximum winter light energy?",
          "options": ["Scrub the epidermal tissue using a dry paintbrush tool", "Soak the foliage array inside a highly concentrated nitrogen solution", "Spray the upper leaf blades with household wax cleaning chemicals", "Wipe away blocking dust layers gently using a clean, damp cloth"],
          "answer": 3
        }
      ],
    },



    "Drama Queen": {
      "beginner": [
        {
          "question": "Why are Drama Queens described as the divas of the plant world in your app lessons?",
          "options": ["They grow thirty feet tall in under a month", "They do not just grow; they feel, and let you know it through a dramatic faint", "They develop thick woody thorns to protect their stem bases", "They absorb high levels of household dust to produce pink flowers"],
          "answer": 1
        },
        {
          "question": "What type of soil mix foundation keeps a Drama Queen's thirsty roots from being left in the dust?",
          "options": ["A gritty sand and fine pebble blend", "A peaty, moisture-retentive mix that stays damp like a wrung-out sponge", "A dense river mud layer packed with heavy clay mats", "A completely dry porous substrate matrix"],
          "answer": 1
        },
        {
          "question": "What clever technique is known as 'The Diva's Secret' to create a root-cooling humidity chamber?",
          "options": ["Submerging the foliage canopy underwater for 24 hours", "Wrapping the stem base tightly in folded newspaper layers", "Double-Potting: keeping a plastic nursery pot inside a decorative outer shell", "Injecting compressed carbon dioxide directly into the gravel foundation"],
          "answer": 2
        },
        {
          "question": "What lighting restriction must be maintained to avoid scorching a Drama Queen's delicate leaves in minutes?",
          "options": ["Keep them out of the spotlight; they prefer low-to-medium indirect light", "Expose them to direct midday noon sun for at least six hours", "Keep them in an enclosed closet corner with zero ambient photons", "Provide high-intensity green grow lights during night hours only"],
          "answer": 0
        },
        {
          "question": "According to your lesson panel, what environmental element acts as a Drama Queen's literal 'oxygen'?",
          "options": ["Stagnant air currents from a cooling fan", "Frequent chemical leaf shining sprays", "High relative humidity levels", "A continuous dosage of liquid nitrogen fertilizer drops"],
          "answer": 2
        },
        {
          "question": "How will a tropical diva plant show its immediate displeasure if indoor heaters or AC dry out the room air?",
          "options": ["Its leaves will crisp up at the edges", "The entire stem will branch into lateral trailing runners", "Its roots will climb out of the bottom drainage holes", "The plant will automatically execute a seasonal winter nap rest"],
          "answer": 0
        },
        {
          "question": "What is the characteristic 'big performance' a diva plant displays the second it gets thirsty?",
          "options": ["It sheds its oldest root tissues to conserve cellular moisture", "It undergoes a complete and dramatic faint", "Its leaf blades turn a solid translucent white color", "It splits its main rosette stem into multiple pup offsets"],
          "answer": 1
        },
        {
          "question": "If your Drama Queen plant performs a dramatic thirst faint, what is the proper emergency action?",
          "options": ["Prune away the collapsed leaf blades immediately from the stem base", "Move it into a pitch-black bathroom and mist it with hot water", "Apply a double dose of half-strength balanced fertilizer drops", "Don't panic—just give them a deep soak"],
          "answer": 3
        },
        {
          "question": "What natural phenomenon is active when a diva plant leaf exudes a prominent water droplet from its tip?",
          "options": ["Epicuticular farina shedding", "Guttation", "Root rot cellular bleeding", "Apical dominance breaking"],
          "answer": 1
        },
        {
          "question": "The light preference of a Drama Queen mimics which natural tropical jungle zone?",
          "options": ["The open, sun-bleached desert savanna border", "The wind-swept alpine high mountain cliff canopy", "The shady floor of a tropical jungle", "An underwater freshwater riverbed layout"],
          "answer": 2
        },
        {
          "question": "Besides avoiding root rot, what visual score does 'The Diva's Secret' double-potting method guarantee for your setup?",
          "options": ["An automatic leaf size multiplication within forty-eight hours", "A complete transition into permanent spring blooming patterns", "It shields lower stem nodes from crawling insect pests entirely", "It keeps the overall aesthetic looking like a perfect 10/10"],
          "answer": 3
        },
        {
          "question": "What are the two recommended tools to maintain a happy diva plant's essential humidity levels?",
          "options": ["A high-powered heating lamp or a dry paintbrush tool", "An uncleaned razor tool or a rough steel scrubbing mesh", "Regular misting or a dedicated humidifier", "A sealed glass terrarium container packed with beach sand"],
          "answer": 2
        }
      ],
      "intermediate": [
        {
          "question": "If you place an intermediate Drama Queen in a drafty hallway or a hot window right away, how will it display its stress?",
          "options": ["It will rapidly shoot up secondary flower buds", "It will automatically drop its leaves to show it is stressed", "Its roots will break through the bottom of the plastic container", "It will change its color spectrum to bright purple"],
          "answer": 1
        },
        {
          "question": "What is the recommended acclimatization timeline to get a diva plant safely into character inside a stable spot?",
          "options": ["Exactly forty-eight hours", "At least two full months", "For the first two weeks", "Only until the top soil layer turns chalky"],
          "answer": 2
        },
        {
          "question": "Why does a Drama Queen require a weak, diluted liquid fertilizer instead of full-strength food?",
          "options": ["Full-strength formulas block the leaves from performing guttation", "It has a delicate stomach, and too much 'salt' in the fertilizer will burn its roots", "High nutrient values cause the leaf cuticle wax to dissolve", "Strong fertilizer chemicals force the root hairs to grow upside down"],
          "answer": 1
        },
        {
          "question": "What symptom should you check for if a diva plant's leaf tips turn brown despite maintaining high humidity?",
          "options": ["Your fertilizer 'food' might be too strong", "The plant has outgrown its moisture-retaining container", "The soil foundation has run completely out of sand grit", "The specimen is entering its permanent winter rest phase"],
          "answer": 0
        },
        {
          "question": "What proper mixing dosage should be utilized when preparing liquid foliage food for intermediate diva maintenance?",
          "options": ["A double dose of maximum crystals", "A 1/4 strength dilution factor", "Pure concentrated drops directly on the stem base", "A single teaspoon mixed with dry perlite grit"],
          "answer": 1
        },
        {
          "question": "Diva plant leaves are thin and lose moisture fast. What texture happens if the surrounding atmosphere lacks juiciness?",
          "options": ["A soft, translucent white slime", "A slippery, oil-coated surface mapping", "A 'crinkly' brown texture", "A firm, thick accordion-like rib arrangement"],
          "answer": 2
        },
        {
          "question": "If your collapsed diva plant exhibits crunchy edges along with a complete faint, what mineral factor might be harming it?",
          "options": ["The soil layer contains far too much perlite grit", "The ambient tap water might be too harsh", "You failed to apply synthetic leaf shining sprays", "The roots are circling the base container holes"],
          "answer": 1
        },
        {
          "question": "What liquid alternative should be prioritized if your household tap water is causing crunchy edges on a diva?",
          "options": ["Boiling mineral water setups", "Highly concentrated liquid nitrogen formulas", "Salty pond water arrays", "Filtered water to keep it happy"],
          "answer": 3
        },
        {
          "question": "When a leaf turns yellow or an old flower dies, where exactly should you make the sanitation cut to save energy?",
          "options": ["Snip it off clean at the base", "Cut exactly 1cm above the nearest leaf branch node", "Slice the terminal growing tip off the main stem structure", "Trim the adjacent root hairs instead of the foliage blade"],
          "answer": 0
        },
        {
          "question": "What metabolic benefit does a sanitation cut provide to an intermediate diva plant?",
          "options": ["It forces the remaining leaves to produce white patches", "It stops the roots from absorbing excessive liquid salts", "It prevents the plant from wasting energy on 'dead' parts", "It triggers the instant creation of a callused offset pup"],
          "answer": 2
        },
        {
          "question": "When an intermediate Drama Queen completely outgrows its container pot, what homes should be prioritized to lock moisture in?",
          "options": ["A porous, unglazed terracotta pot matrix", "An open, wind-swept wire basket frame", "A plastic or glazed ceramic pot", "A sealed decorative glass terrarium chamber"],
          "answer": 2
        },
        {
          "question": "What root precaution must be strictly observed when executing an advanced repotting operation on a sensitive diva?",
          "options": ["Wash the root hairs entirely under a high pressure stream", "Don't shake the dirt off its roots too hard; it hates having them disturbed", "Prune away at least half of the lateral root network anchors", "Allow the raw root cluster to dry out in the sun for two days"],
          "answer": 1
        }
      ],
      "advanced": [
        {
          "question": "How are the roots of an advanced Drama Queen described during a replotting session?",
          "options": ["Thick, woody taproots designed to store water", "Like fine hair—very fragile and very shy", "Aggressive, creeping horizontal rhizomes", "Coarse, air-breathing nodes that need heavy pruning"],
          "answer": 1
        },
        {
          "question": "What will happen if you attempt to brush the old cohesive soil off an advanced Drama Queen's root ball?",
          "options": ["The root ball will immediately generate a tiny pink rosette clone", "It breaks apical dominance and triggers vertical canopy extension", "The plant will go into a deep sulk and drop its leaves for weeks", "It forces the epicuticular wax farina layer to turn white"],
          "answer": 2
        },
        {
          "question": "When executing a 'Gentle Shift' replotting task, what condition keeps the intact root ball safest?",
          "options": ["Move it into a slightly larger pot and leave the roots completely alone", "Wash the soil away completely under a high-pressure faucet stream", "Bury the base nodes five inches deep under gritty sand layers", "Move it to a container pot that is at least four sizes larger"],
          "answer": 0
        },
        {
          "question": "Unlike tropical climbers, how does an advanced Drama Queen reject standard propagation?",
          "options": ["It can only be cloned by boiling its terminal growing tips", "It requires synthetic leaf shiner chemicals to produce seed structures", "It must be left in total darkness for three weeks to trigger runners", "It does not grow from single leaves or stem snips"],
          "answer": 3
        },
        {
          "question": "To successfully complete a 'buy one, get one free' propagation deal on a diva plant, what must you locate?",
          "options": ["Where the roots have naturally split into 'clumps'", "The brown bump node zone where the leaf meets the stem", "The hard callused offset scab on the side of the main rosette", "A trailing aerial anchor structure growing towards a moss pole"],
          "answer": 0
        },
        {
          "question": "What is the official name for the state a diva plant enters when its leaves roll inward like 'cigars'?",
          "options": ["Winter Nap Rest Phase", "Apical Sulk Mode", "Emergency Mode", "Guttation Crisis State"],
          "answer": 2
        },
        {
          "question": "Why does an advanced Drama Queen roll its leaves into tight tubes during a humidity crisis?",
          "options": ["To protect its fragile, fine hair roots from a freezing soil draft", "To trap moisture inside and hide from the dry air", "To signal that it has completely rotted from flooded water banks", "To absorb maximum household dust particles for mineral conversion"],
          "answer": 1
        },
        {
          "question": "True or False: When a diva plant's leaves start curling inward like 'cigars,' it means the plant is actively dying.",
          "options": ["True; it is a sign of irreversible hypoxic root collapse", "False; it is just executing a routine seasonal winter nap sleep", "True; the plant has run out of its stored leaf reservoir storage", "False; it is not dying, it is just hiding from the dry air"],
          "answer": 3
        },
        {
          "question": "What immediate action must be taken to help a diva plant uncurl its rolled leaves?",
          "options": ["Increase the humidity immediately using a humidifier or a pebble tray", "Apply a high-nitrogen balanced fertilizer drop formula directly over its neck", "Move it to a hot windowsill with direct, scorching noon sun exposure", "Prune the rolled leaf tubes off clean at the base using uncleaned shears"],
          "answer": 0
        },
        {
          "question": "According to your app's graphic, what exactly is a pebble tray used to combat dry air?",
          "options": ["A gritty foundation of dry pumice and fine sand elements", "A decorative ceramic outer shell that seals off drainage holes", "A tray of water and stones placed underneath the container pot", "A sealed glass terrarium chamber packed with charcoal filters"],
          "answer": 2
        },
        {
          "question": "What is the correct manual method to split a mature diva plant clump during propagation?",
          "options": ["Slice the main root ball in half using a heavy serrated garden saw", "Gently pull the natural clumps apart and give the new twin its own pot", "Submerge the root system in hot water until the soil washes away", "Cut the stem sections precisely 1cm above the lowest leaf node line"],
          "answer": 1
        },
        {
          "question": "What specific pot type is visually highlighted in the 'Gentle Shift' lesson panel for the advanced diva's new home?",
          "options": ["An open wire mesh basket frame with zero bottom coverage", "A completely sealed decorative metallic vase base", "A porous, unglazed desert terracotta container structure", "A glazed ceramic pot with a drainage hole"],
          "answer": 3
        }
      ],
    },


    "Slow Grower": {
      "beginner": [
        {
          "question": "What is happening beneath the surface when a Slow Grower plant isn't producing any new leaves?",
          "options": ["The root network is slowly dissolving its stored sugars", "It is charging its 'Biological Battery' using thick underground rhizomes", "The plant is entering a permanent structural decay state", "It is actively absorbing ambient household dust particles"],
          "answer": 1
        },
        {
          "question": "How long can a glowing, biologically charged rhizome store energy to keep your slow grower safe?",
          "options": ["For months of energy, allowing survival even if you forget it exists", "Only for a maximum of forty-eight hours stretch", "Exactly two weeks before the root system collapses completely", "For a single winter week before requiring heavy fertilizer injections"],
          "answer": 0
        },
        {
          "question": "What type of soil foundation do low light slow growers require to prevent root rot in the dark?",
          "options": ["A dense, organic river mud layer that stays constantly soggy", "A peaty compost blend that mimics thick rainforest floors", "A sandy, well-draining cactus mix that stays loose and dry", "Pure fine beach silt with zero porosity elements"],
          "answer": 2
        },
        {
          "question": "What dangerous condition can happen to a slow grower's storage roots if left in rich, wet soil?",
          "options": ["They will automatically branch out into lateral trailing runners", "They will begin rotting in the dark", "They reverse direction to push up out of the pot container base", "They lose their epicuticular waxy waterproof shield"],
          "answer": 1
        },
        {
          "question": "What unique potting condition do structural low-light plants actually prefer to stay compact and happy?",
          "options": ["Being completely 'root-bound' inside a small, sturdy pot", "An oversized container pot with lots of extra open soil space", "A sealed glass terrarium chamber packed with charcoal filters", "An open wire mesh basket frame with zero lateral support"],
          "answer": 0
        },
        {
          "question": "Why is a container pot that is too large considered dangerous for a slow-growing specimen?",
          "options": ["It forces the basal nodes to split into stringy extensions", "The open space blocks out ambient lighting spectrum fields", "It holds too much water, which can easily suffocate the plant", "The root hairs will wrap around the main stem base tightly"],
          "answer": 2
        },
        {
          "question": "Why are slow-growing shade tolerators considered the ultimate low-maintenance roommates?",
          "options": ["They can grow five feet a week under direct sunlight", "They release high levels of visible moisture droplets at night", "They don't require any form of potting soil medium to survive", "They can thrive in the dimmest corners of your room"],
          "answer": 3
        },
        {
          "question": "What leaf adaptation allows an indoor air-purifier plant to lock in its moisture so efficiently?",
          "options": ["A network of sharp, protective defensive spine tips", "Thick, waterproof leaves covered in a waxy cuticle", "Paper-thin leaf blades that drop off during a dry spell", "Translucent window panes that reflect incoming midday light"],
          "answer": 1
        },
        {
          "question": "How should you manage a spray bottle when caring for your tough-skinned slow growers?",
          "options": ["Misted air is their primary form of nutrient absorption", "Drench the upper leaf surfaces with heavy mist every afternoon", "They don't need misting; the dry air of a typical office or dorm is just fine", "Spray the soil base hourly to keep the humidity level maxed out"],
          "answer": 2
        },
        {
          "question": "What is the optimal water frequency rule for a beginner low light slow grower?",
          "options": ["Keep the soil medium consistently damp like a wrung-out sponge", "Flood the container until a muddy pool forms every single morning", "Only water when the soil is dry all the way to the bottom—sometimes once a month", "Apply exactly three drops of water directly over the plant neck weekly"],
          "answer": 2
        },
        {
          "question": "If you completely forget to water your tough slow grower for a couple of weeks, how will it react?",
          "options": ["It will instantly undergo a complete and dramatic faint performance", "They won't mind, thanks to their thick moisture-locking assets", "The plant will automatically execute a 1/4 strength pruning cut", "Its underground rhizome battery will completely drain within hours"],
          "answer": 1
        },
        {
          "question": "When selecting a new pot for a slow grower, what core principle aligns with the 'less is more' lesson theme?",
          "options": ["A spacious metallic vase to allow maximum lateral root expansion", "A tall container with a completely sealed base devoid of drainage holes", "A wide glass enclosure filled with highly concentrated liquid food", "A small, sturdy pot that keeps their environment snug and secure"],
          "answer": 3
        }
      ],
      "intermediate": [
        {
          "question": "Why is an intermediate slow grower considered a low-energy specialist during acclimatization?",
          "options": ["It requires a high-intensity grow light system set to warm temperatures", "It won't go into shock in a low-light spot as long as you keep it away from the 'scary' direct sun", "It must be placed in a hot window for the first two weeks to jumpstart growth", "It automatically sheds its thick leaves if kept under complete room shade zones"],
          "answer": 1
        },
        {
          "question": "What structural disaster happens to a slow grower if you water the soil while it is still damp?",
          "options": ["The plant will quickly split into multiple lateral runner pups", "The leaf blades will turn a solid dark red color from mineral toxicity", "It will literally melt from the roots up", "The stem nodes will permanently stop producing their protective waxy cuticles"],
          "answer": 2
        },
        {
          "question": "In a dim room, how long should you typically wait for a slow grower's soil to dry all the way to the bottom?",
          "options": ["Exactly forty-eight hours stretch", "Around 3 or 4 weeks because it drinks very slowly", "No more than seven calendar days maximum", "At least three entire months between light mistings"],
          "answer": 1
        },
        {
          "question": "Your slow-growing companion is on a permanent diet. What is its ideal routine feeding schedule?",
          "options": ["A diluted, balanced fertilizer maybe once in the spring and once in the summer", "A full-strength high-nitrogen dose every 14 days during growing months", "Liquid foliage drops applied directly over its neck every winter afternoon", "An asymmetric mineral grit blend mixed with wet mud weekly"],
          "answer": 0
        },
        {
          "question": "What dangerous maintenance error causes 'fertilizer burn' on an intermediate slow grower?",
          "options": ["Mixing the liquid droplets with pure distilled water instead of tap streams", "Feeding the plant while its underground rhizome battery is glowing", "Applying more fuel than once in spring and summer, because it can't use the energy fast enough", "Failing to clean the waxy leaf cuticles with a damp cloth right after feeding"],
          "answer": 2
        },
        {
          "question": "Your slow grower lives in a dark corner. Why does leaving dust on its waxy leaves resemble wearing a blindfold?",
          "options": ["It attracts crawling insect pests to hide inside the leaf joints", "It prevents the plant from being able to 'eat' the dim light properly", "It causes the leaf margins to turn yellow and mushy within days", "It blocks the root network from performing its month-long anchoring phase"],
          "answer": 1
        },
        {
          "question": "According to your app's troubleshooting module, what does a single yellow and mushy leaf indicate?",
          "options": ["The plant is perfectly fine and executing its normal relaxed pace", "The specimen is severely underwatered and its storage vault is empty", "It is a clear sign of severe overwatering and you must check for root rot", "The surrounding room atmosphere lacks a high-powered mist humidifier"],
          "answer": 2
        },
        {
          "question": "If your slow grower shows absolutely zero foliage growth for 6 months, how should you respond?",
          "options": ["Don't worry—that's just my nature. As long as it is green and firm, it's perfectly fine", "Apply a double dose of concentrated liquid fertilizer drops immediately to fix it", "Prune away the highest terminal stem tips to break apical dominance", "Uproot the plant to check if the underground rhizome has frozen solid"],
          "answer": 0
        },
        {
          "question": "What slow-growing behavioral trait explains why they tolerate seemingly heavy neglect?",
          "options": ["They can reverse their internal water flow to capture room humidity structures", "They have a low metabolic pace and an underground root system that holds a massive thirst", "They do not use traditional stomata cells to process ambient carbon dioxide", "They undergo a long 'winter nap' that lasts for nine months out of the year"],
          "answer": 2
        },
        {
          "question": "When a slow grower leaf turns yellow or a flower dies, where should you make the sanitation cut?",
          "options": ["Precisely 1cm above the highest active stem node line", "Snip it off at the base to prevent wasting energy on 'dead' parts", "Slice the leaf blade horizontally in half using an uncleaned blade tool", "Remove the entire central root hair network associated with that branch section"],
          "answer": 1
        },
        {
          "question": "What consequence occurs if you prune or give a permanent 'haircut' to a non-stringy slow grower?",
          "options": ["It will cause the remaining leaves to turn brown and soft within minutes", "It blocks the root environment from expanding into a larger closet container", "It forces the plant to waste its limited water bank reserves on raw open wounds", "It ruins its star-like look; you should only snip ends if it gets long and stringy"],
          "answer": 2
        },
        {
          "question": "When checking an advanced slow grower's roots, what conditions indicate it is finally time to upgrade its pot size?",
          "options": ["When the soil matrix remains wet and damp for more than three straight weeks", "If the oldest bottom leaves start wrinkling and shedding farina powder sunscreen", "When you see its roots circling the bottom of the pot or coming out of the holes", "Once the main green rosette body changes its color spectrum to a deep purple tone"],
          "answer": 2
        }
      ],
      "advanced": [
        {
          "question": "What extreme physical signal indicates an advanced slow grower can no longer tolerate its 'tight hug' and must be repotted?",
          "options": ["The highest leaf blades turn bright red from ambient light shock", "When its roots literally start to bend or crack its plastic pot", "The entire waxy cuticle layer begins to peel away like paper", "The basal nodes split automatically into trailing runners"],
          "answer": 1
        },
        {
          "question": "Why does an advanced slow grower explicitly require a heavy and sturdy pot when moving to a new home?",
          "options": ["To maximize the growth speed of its underground root hairs", "To keep the soil packed tightly so moisture cannot escape", "So that the tall, structural plant does not tip over", "To force the thick underground rhizomes to expand twice as fast"],
          "answer": 2
        },
        {
          "question": "When building a new soil foundation for an advanced slow grower, what mix should be utilized?",
          "options": ["A dense river mud mix packed with heavy organic clay", "A rich, moisture-retaining peaty blend that mimics jungle floors", "Pure compost sheets that keep the root ball highly saturated", "A mix that is mostly grit and sand so it doesn't 'drown'"],
          "answer": 3
        },
        {
          "question": "How long should you let the raw cut end of a slow grower leaf slice dry before exposing it to propagation water?",
          "options": ["Let the end dry for a day", "Exactly forty-eight hours stretch", "No more than one single hour", "At least one full week until a hard scab forms"],
          "answer": 0
        },
        {
          "question": "When executing the 'Slow Clone' technique in a small glass jar, how should the leaf cutting be placed?",
          "options": ["Submerged completely upside down inside a thick layer of fine gravel", "Resting flat on top of bone-dry sand without any liquid contact", "Put it in a tiny bit of water after letting the end dry", "Suspended in mid-air over a steaming humid tray system"],
          "answer": 2
        },
        {
          "question": "What specific geometry can be seen when zooming in on the cutting base in the 'Slow Clone' propagation station?",
          "options": ["A smooth horizontal cut line", "A multi-segmented serrated margin", "A distinct V-shape cut", "A jagged, randomly torn fiber pattern"],
          "answer": 2
        },
        {
          "question": "If your water propagation leaf cutting shows no baby sprout after several weeks, what indicates it is still working on it?",
          "options": ["As long as the leaf is still green and firm", "If the water in the glass jar turns a dark brown color", "When the waxy cuticle layer starts to develop white powder farina", "If the highest tip of the leaf cutting curls inward like a cigar"],
          "answer": 0
        },
        {
          "question": "What is the name of the seasonal winter adaptation stage that advanced slow growers enter during the cool months?",
          "options": ["The Emergency Mode Phase", "The 'Total Silence' Phase", "The Basal Sulk State", "The Guttation Crisis Cycle"],
          "answer": 1
        },
        {
          "question": "What metabolic shift occurs when a slow grower becomes a 'master of stillness' in the winter?",
          "options": ["It increases its internal respiration rate to generate warmth", "It almost completely stops breathing and drinking", "It opens its stomata constantly to catch dimmer winter light", "It sheds its oldest root tissues to charge its biological battery"],
          "answer": 1
        },
        {
          "question": "What dangerous root structural damage happens if you use a watering can on a slow grower during November, December, or January?",
          "options": ["The root hairs will reverse direction and push out of the soil", "The water will just sit there and rot its roots because it's not using it", "The root cells will swell up and break the container pot automatically", "It triggers the underground rhizome battery to short-circuit and melt"],
          "answer": 1
        },
        {
          "question": "How long might it realistically take before you see a baby sprout emerge from a slow grower leaf cutting?",
          "options": ["Exactly forty-eight hours stretch", "Just 7 to 14 days after initial submersion", "It might take months, as good things take time", "Never; it requires a minimum of a full calendar year"],
          "answer": 2
        },
        {
          "question": "What visual detail is highlighted about the snake plant's appearance during its months of winter 'Total Silence' care?",
          "options": ["It displays vibrant pink stress colors across its leaf margins", "It shrinks down to exactly half of its original summer height", "It grows a massive central flower bud structure overnight", "The snake plant looks exactly the same, requiring you to put the watering can away"],
          "answer": 3
        }
      ],
    },

    "Air Purifiers": {
      "beginner": [
        {
          "question": "Even as babies hanging from a mother plant, what high-tech superpower do 'spiderettes' possess?",
          "options": ["They spin microscopic webs to capture scale insects", "They are already specialized to trap toxins and release pure oxygen", "They store months of water energy in underground rhizome tanks", "They immediately fold inward into tubes to hide from low humidity"],
          "answer": 1
        },
        {
          "question": "What kind of base soil consistency do hardworking air purifiers need?",
          "options": ["A dense river clay mixture that packs tightly", "A gritty sand foundation that stays bone-dry for weeks", "A 'fluffy' soil mix that holds just enough moisture", "A heavy, waterlogged peat mat that resembles a swamp"],
          "answer": 2
        },
        {
          "question": "What is the danger of letting an air purifier's potting environment become an absolute 'swamp'?",
          "options": ["The leaves will instantly double their epicuticular farina wax", "The roots will suffocate and fail to keep the leaves safely hydrated", "It triggers the basal nodes to grow long, trailing thorns", "The plant will lock its waxy cuticle and stop producing oxygen"],
          "answer": 1
        },
        {
          "question": "When styling your air purifiers in hanging baskets, what critical feature must the inner pot have?",
          "options": ["A completely sealed glass base with zero porosity", "Thick decorative metallic insulation shields", "A tall lid attachment to block out ambient draft currents", "Plenty of drainage holes to ensure healthy airflow"],
          "answer": 3
        },
        {
          "question": "How does ensuring proper airflow at the base pot help your air purifiers perform better?",
          "options": ["Roots that breathe better help the leaves clean the air better", "It lowers the soil temperature by exactly twenty degrees", "It forces the underground rhizome battery to glow brighter", "It stops the waxy cuticle from collecting household dust layers"],
          "answer": 0
        },
        {
          "question": "What lighting crisis happens if you put an air-scrubbing plant in harsh, direct noon sunlight?",
          "options": ["The plant will quickly split into multiple lateral runner offsets", "The intense sun can easily bleach their air-scrubbing leaves", "Its leaves will immediately roll inward like tight cigars", "The root system will reverse direction and push out of the pot"],
          "answer": 1
        },
        {
          "question": "Where is the ideal sun spot to provide the perfect soft glow an air purifier prefers?",
          "options": ["A pitch-black windowless bathroom closet corner", "An outdoor open desert savanna border layout", "A well-lit study area out of the direct sun spotlight", "Directly against a south-facing, unshaded window pane"],
          "answer": 2
        },
        {
          "question": "Why is dust considered the ultimate enemy of a high-tech air-purifying leaf?",
          "options": ["Dust triggers the plant to enter a permanent winter nap dormancy", "Dust strips away the specialized balanced fertilizer salt minerals", "A dusty leaf can't breathe or clean the air properly", "Dust causes the thin fine hair roots to rot within minutes"],
          "answer": 2
        },
        {
          "question": "What simple maintenance routine keeps your plant's air 'filters' clear and working at 100%?",
          "options": ["A heavy weekly scrubbing using a rough steel wire brush", "Applying concentrated leaf shiner household chemicals daily", "Pouring boiling water over the leaf blades once a month", "Giving them a quick wipe or a light misting"],
          "answer": 3
        },
        {
          "question": "What is the correct routine schedule for giving your air purifiers a 'Refreshing Rinse' drink?",
          "options": ["Water them when the top of the soil feels dry", "Drench the soil structure up to the top rim every single morning", "Withhold water completely until the leaves perform a dramatic faint", "Apply exactly three drops of fluid directly over the plant neck hourly"],
          "answer": 0
        },
        {
          "question": "According to LeafLeap gameplay mechanics, what reward do you unlock for keeping your air purifiers consistently hydrated?",
          "options": ["An automatic level-up bypass shortcut to the advanced tier", "A double XP bonus multiplier that lasts for forty-eight hours", "You'll unlock your next Item Drop for a cleaner garden", "A rare synthetic fertilizer drop kit for your plant journal"],
          "answer": 2
        },
        {
          "question": "What visual feature is displayed on the UI shield icon when an air purifier is given a weekly refresh check?",
          "options": ["A stylized cactus icon with accordion ribs", "A miniature pink rosette sprout graphic", "A sharp protective thorn cluster boundary", "A pristine, glowing green triple-leaf emblem"],
          "answer": 3
        }
      ],
      "intermediate": [
        {
          "question": "What happens if a newly introduced intermediate air purifier is placed in a spot that is too dark right away?",
          "options": ["It will immediately double its water consumption speed", "It will stop 'cleaning' and go into survival mode", "It shoots up vertical running nodes to find tree canopies", "The plant will automatically drop its youngest pup offsets"],
          "answer": 1
        },
        {
          "question": "What is the required acclimatization period to safely calibrate an air purifier's filters?",
          "options": ["Keep it in a spot with moderate light and stable temperatures for 10 days", "Exactly forty-eight hours under direct midday sunlight windows", "A minimum of three consecutive weeks inside a dark closet hallway", "Only until the top soil moisture level reads twenty percent capacity"],
          "answer": 0
        },
        {
          "question": "Unlike slow growers, how active are intermediate air purifiers when it comes to their soil moisture preference?",
          "options": ["They prefer their soil to remain bone-dry for months at a time", "They want a soaked swamp layout with stagnant water pooling daily", "They like soil to stay slightly moist—never bone-dry, but never a swamp either", "They absorb liquid resources strictly through ambient leaf cuticle pores"],
          "answer": 2
        },
        {
          "question": "How frequently should you feed an intermediate air purifier to keep its air-scrubbing filters strong?",
          "options": ["Give me balanced liquid fertilizer once a month in the spring and summer", "Apply concentrated nitrogen powder granules every 14 days directly", "Every single morning during the cold, dark winter rest phase", "Only when the soil baseline displays a completely saturated puddle status"],
          "answer": 0
        },
        {
          "question": "What is the core reason why active air purifiers require routine fertilizer fuel during sunny seasons?",
          "options": ["To raise the internal cell wall resistance against strong room drafts", "To protect the underground rhizome block from freezing solid in the dark", "To grow new leaves to replace the old ones used for scrubbing the air", "To stop the waxy waterproof cuticles from cracking under low humidity"],
          "answer": 2
        },
        {
          "question": "What structural problem is described by the lesson phrase 'dirty leaves = clogged pores'?",
          "options": ["The plant will reverse its internal turgor pressure alignment", "The root ball will instantly go into a deep sulk for weeks", "The nodes will permanently stop producing lateral trailing runners", "I trap pollutants, my leaves get dirty fast, and I can't breathe through the dust"],
          "answer": 3
        },
        {
          "question": "What grooming method is recommended to clear off dust blockages from an intermediate air purifier?",
          "options": ["Give me a gentle shower or wipe my leaves for a monthly wash", "Scrub the leaf blades firmly using a dry paintbrush tool weekly", "Apply synthetic shiner oils over the upper surface every afternoon", "Soak the entire container under a high-pressure stream for 24 hours"],
          "answer": 0
        },
        {
          "question": "According to the troubleshooting guidelines, what do brown tips on an air purifier leaf usually indicate?",
          "options": ["The plant is starving for direct noon-day sun exposure spotlighting", "Your tap water has too many chemicals or the air is dry", "The potting mix lacks a loose, high-quality sand and grit ratio", "The root network has outgrown its current container size limits"],
          "answer": 1
        },
        {
          "question": "What symptom warns you that an intermediate air purifier is drowning in too much water?",
          "options": ["The highest leaves turn a solid translucent white shade", "The leaf margins display bright purple stress spots", "The appearance of soft, yellow, drooping leaves", "The main stem nodes crack and leak thick milky latex sap"],
          "answer": 2
        },
        {
          "question": "Under what exact condition should an old leaf be completely snipped off at the base?",
          "options": ["As soon as it shows a single microscopic fungal spot on its tip", "If a leaf is more than 50% brown, to direct energy away from dying parts", "When the epicuticular farina powder sunscreen begins to flake off", "If it blocks available winter light from hitting the lower base nodes"],
          "answer": 1
        },
        {
          "question": "When trimming damaged tips that are less than half brown, what layout design must be followed?",
          "options": ["Cut the leaf blade horizontally in half with a straight line", "Prune the entire leaf branch off clean from the central stem ball", "Follow the natural shape of the leaf when snipping the old parts", "Slice the adjacent root hair networks instead of the foliage surface"],
          "answer": 2
        },
        {
          "question": "When an air purifier outgrows its cubicle, what type of mix should be used during the repotting stage?",
          "options": ["A dense river mud foundation that packs tightly to retain fluids", "A heavy, waterlogged peat moss base that creates a marsh structure", "A completely dry sand matrix devoid of macro-porosity elements", "A loose, high-quality mix so my roots can 'breathe'"],
          "answer": 3
        }
      ],
      "advanced": [
        {
          "question": "What root state is described as a solid 'nest' where an advanced air purifier cannot drink or breathe properly?",
          "options": ["A loose radial root strand web", "A thick, solid mat or 'nest' (root-bound)", "An upward-growing aerial anchor network", "A completely decomposed root-hypoxia zone"],
          "answer": 1
        },
        {
          "question": "When moving a heavily root-bound air purifier to a new home, how much larger should the new container pot be?",
          "options": ["Exactly five inches deeper", "At least three times the original depth", "A new pot that is 2 inches wider", "Keep the exact same size but remove all lateral roots"],
          "answer": 2
        },
        {
          "question": "What manual action should you perform on an air purifier's root ball during an advanced repotting operation to wake them up?",
          "options": ["Gently tickle or loosen the outer roots", "Wash the root system completely under boiling water", "Slice the root ball cleanly in half with a serrated saw", "Let the raw roots dry in direct noon sunlight for two days"],
          "answer": 0
        },
        {
          "question": "What composition makes up the fresh, airy soil required to give your repotted air purifier the energy to pump out clean oxygen?",
          "options": ["Dense river clay mats mixed with organic compost", "Pure fine beach silt with zero macro-porosity elements", "Dry coarse sand grit devoid of any organic material", "A 'fluffy,' airy soil mix with lots of peat and perlite"],
          "answer": 3
        },
        {
          "question": "According to the propagation lesson, what is the endearing term given to the little baby plants hanging from an air purifier's runner stems?",
          "options": ["A spiderette or baby plant", "A callused offset pup", "A structural rhizome tuber", "A lateral climbing tendril"],
          "answer": 0
        },
        {
          "question": "What unique alternative propagation method can be used for spiderettes before they are separated from the mother plant?",
          "options": ["Boil the runner stems to encourage instant cell division", "Keep the attached babies in complete pitch darkness for three weeks", "Apply concentrated foliage fertilizer directly onto the fresh open wound area", "Let them sit in a small pot of soil while still attached to the mother plant"],
          "answer": 3
        },
        {
          "question": "When propagating a baby spiderette in a water jar, what visual milestone indicates they are officially ready to move into their own 'apartment' pot?",
          "options": ["When the waxy waterproof cuticle layer begins to peel away", "As soon as the upper leaf blades double their fenestrations", "Once they develop roots or visible root nubs in the water propagation jar", "When the basal node splits into horizontal trailing runners"],
          "answer": 2
        },
        {
          "question": "What seasonal title describes an air purifier's behavior during darker months when it struggles to find enough light to keep cleaning air?",
          "options": ["The Emergency Mode Phase", "The 'Light Hunter' Phase", "The Basal Sulk State", "The Guttation Crisis Cycle"],
          "answer": 1
        },
        {
          "question": "When moving a 'Light Hunter' air purifier closer to a window in the winter, what critical hazard must you strictly avoid?",
          "options": ["Keep it a little closer to the window, but away from cold glass", "Placing it near a high-powered mist humidifier device", "Allowing any indirect light to hit its waxy cuticle layer", "Exposing its soil base to airy grit amendments"],
          "answer": 0
        },
        {
          "question": "What specific tool and routine are highlighted in the advanced seasonal adaptation lesson to help your air purifier 'eat' sunlight properly?",
          "options": ["Applying synthetic leaf shiner household chemicals with a wire brush", "Spraying the foliage array with high-nitrogen formulas daily", "Wiping the dust off its leaves using a microfiber cloth", "Submerging the entire canopy under a high-pressure faucet stream monthly"],
          "answer": 2
        },
        {
          "question": "Why does a 'Light Hunter' air purifier require a heavy pot when placed on a table near a window during seasonal shifts?",
          "options": ["To increase the total amount of water the container soil can hold", "To force the fine hair roots to transition into thick rhizomes", "To block out ambient household draft currents from reaching the soil bed", "Use a heavy pot for stability so it doesn't tip over"],
          "answer": 3
        },
        {
          "question": "What consequence occurs if you ignore a root-bound air purifier whose roots have formed a solid 'nest'?",
          "options": ["The plant will automatically double its oxygen output metrics", "When my roots become a solid 'nest,' I can't drink or breathe properly", "It will shed its waxy waterproof cuticles within forty-eight hours", "It breaks apical dominance and turns into a climbing vine"],
          "answer": 1
        }
      ],
    },


    "Soft Herb": {
      "beginner": [
        {
          "question": "What is packed inside a soft herb's tiny flavor blueprint seed casing?",
          "options": ["A dense network of non-vascular root mats", "A rush of aromatic oils", "A thick layer of epicuticular sunscreen wax", "A localized storage of structural starch tubers"],
          "answer": 1
        },
        {
          "question": "How do hungry soft herbs utilize sunlight over just a few short weeks?",
          "options": ["They enter a permanent dormancy phase", "They use it to grow at double-speed, turning sunlight into flavor", "They shed their oldest root hairs to generate warmth", "They alter their cell walls to block out ambient light wavelengths"],
          "answer": 1
        },
        {
          "question": "What type of growing medium serves as the secret fuel to achieve lush, green herb leaves?",
          "options": ["A fine beach sand foundation completely devoid of nutrients", "A heavy, tight river mud base packed with dense clay mats", "A rich, loamy soil packed with nutrients that lets excess water escape", "A completely dry, porous mineral-heavy cactus matrix"],
          "answer": 2
        },
        {
          "question": "Soft herbs love to branch out. What shape of container pot should you select for their maximum horizontal expansion?",
          "options": ["Use a wider pot rather than a deep one", "A tall, narrow cylindrical glass tube", "A completely sealed decorative vase without any bottom openings", "An enclosed miniature box container that restricts root spread"],
          "answer": 0
        },
        {
          "question": "What critical feature must you always ensure your herb pot has to keep the roots fresh and active?",
          "options": ["Built-in insulation heating pads", "An extra tall humidity lid attachment", "Bright, colorful neon paint coatings", "Drainage holes"],
          "answer": 3
        },
        {
          "question": "Sunlight is the ultimate ingredient. How many hours of bright light do soft herbs crave daily?",
          "options": ["A maximum of thirty minutes of soft morning shadow", "At least 6 hours of bright light", "Exactly twelve hours of direct, unshaded noon-day heat", "They require complete darkness to synthesize aromatic oils"],
          "answer": 1
        },
        {
          "question": "What happens to a soft herb's characteristics the more sunlight exposure it receives?",
          "options": ["Its leaves turn paper-thin and drop off immediately", "The main stem structure will crack and bleed white latex sap", "The stronger their aroma and flavor will be", "It completely stops absorbing any liquid resources from the soil"],
          "answer": 2
        },
        {
          "question": "While soft herbs appreciate moisture, what type of environmental atmosphere do they absolutely hate?",
          "options": ["A gentle, breezy airflow circuit", "Filtered room light currents", "Stagnant air", "Cool kitchen windowsill placements"],
          "answer": 2
        },
        {
          "question": "What dangerous condition does good air circulation prevent from forming on an herb's tender stems?",
          "options": ["Mold", "Sharp defensive spine tips", "Variegated white chimera cell patches", "Aggressive horizontal running runners"],
          "answer": 0
        },
        {
          "question": "Where should you keep your herb plants near a breeze to maintain their true nature?",
          "options": ["Deep inside a windowless bathroom closet floor", "Buried under dry sand layers inside a sealed chamber", "Suspended over a high-temperature streaming tray setup", "Keep them near a breeze to keep the 'Soft' in Soft Herb"],
          "answer": 3
        },
        {
          "question": "Soft herbs are exceptionally thirsty! When should you perform a daily refresh drink check?",
          "options": ["Water them whenever the top of the soil feels dry to the touch", "Only when the foliage displays a complete and dramatic collapse faint", "Drench the soil structure until a muddy puddle pools every afternoon", "Apply exactly three drops of fluid directly over the stem neck hourly"],
          "answer": 0
        },
        {
          "question": "According to the LeafLeap reward system, what do you unlock by keeping your soft herbs properly hydrated?",
          "options": ["An automatic level-up bypass shortcut to the advanced tier screen", "A double XP bonus multiplier that lasts for a forty-eight hour stretch", "A rare synthetic fertilizer drop kit for your plant journal records", "Your final Item Drop for the herb garden"],
          "answer": 3
        }
      ],
      "intermediate": [
        {
          "question": "What is the recommended sun acclimation timeline when moving a soft herb from a store to its permanent sunny spot?",
          "options": ["Move it directly into full afternoon sun on day one", "Keep it in complete pitch darkness for two weeks", "Move it to its permanent sunny spot gradually over 5 days", "Only expose it to direct sunlight for ten minutes a week"],
          "answer": 2
        },
        {
          "question": "What happens if you place a greenhouse-raised soft herb into scorching 12:00 PM sun on day one?",
          "options": ["Its tender leaves will wilt and turn white", "It will automatically double its essential oil production", "Its roots will break through the bottom of the container", "It triggers the plant to enter winter dormancy immediately"],
          "answer": 0
        },
        {
          "question": "Why do soft herbs qualify as heavy drinkers that require a check every single morning?",
          "options": ["They use water to shield their stems from cold room drafts", "Because they grow fast and have thin leaves, they lose water quickly", "They require muddy water puddles to produce white flower buds", "They absorb liquid resources strictly through ambient stem pores"],
          "answer": 1
        },
        {
          "question": "What structural flaw happens to a fast-growing soft herb if you let it stay dry for more than a day?",
          "options": ["Its leaf margins will become covered in a waxy protective cuticle", "The underground root matrix will expand into thick storage rhizomes", "It will stop growing entirely and change its color to bright purple", "It will become bitter and woody"],
          "answer": 3
        },
        {
          "question": "How frequently should you feed a fast-growing herb factory to keep its essential oil production high?",
          "options": ["Give it liquid organic fertilizer every 2 weeks", "Apply synthetic chemical crystals once every three months", "Drench the soil base with heavy mineral feeds every single morning", "Only feed it when the leaves completely collapse flat against the pot"],
          "answer": 0
        },
        {
          "question": "What specific organic liquid fuels are recommended to keep your soft herbs healthy and tasty?",
          "options": ["Concentrated nitrogen formulas mixed with fine sand grit", "Organic seaweed or compost tea", "Boiling mineral water solutions mixed with peat moss", "Liquid fish emulsion applied exclusively during winter dark hours"],
          "answer": 1
        },
        {
          "question": "Why is ensuring good airflow inside a dense herb 'bush' critical for its grooming routine?",
          "options": ["It insulates the outer leaf blades against low humidity drops", "It prevents white mold (powdery mildew) from growing on its leaves", "It forces the plant to redirect its energy into horizontal expansion", "It stops the terminal growing tips from stretching tall and skinny"],
          "answer": 1
        },
        {
          "question": "According to your app's troubleshooting module, what is happening when an herb shoots up flower buds and is 'bolting'?",
          "options": ["The plant is entering its natural seasonal anchoring phase", "The roots have run out of space inside the moisture-retentive bed", "Its leaves will stop tasting good, so snip those flowers off immediately", "The specimen has successfully completed its sun acclimation path"],
          "answer": 2
        },
        {
          "question": "If an herb plant becomes tall, skinny, and lanky, what 'body language' message is it sending?",
          "options": ["It is 'stretching' because it needs more sunlight", "The root ball environment has been flooded with too much water", "It has successfully adjusted its fluids to block out direct heat", "The soil compost matrix lacks a loose perlite and bark ratio"],
          "answer": 0
        },
        {
          "question": "What dangerous harvesting error actually makes a soft herb plant grow thin and lanky?",
          "options": ["Pinching off the flower buds right when they start to emerge", "Pruning the sideways branches instead of the central stem alignment", "Mixing organic seaweed tea with standard tap water variables", "Pulling leaves only from the bottom makes it thin"],
          "answer": 3
        },
        {
          "question": "What is the correct pruning method to maximize your soft herb's growth and productivity?",
          "options": ["Avoid touching the plant at all and let it grow lanky", "Cut the central root ball in half during the active summer weeks", "Harvest regular snips from the top to encourage bushy growth", "Remove all the lateral branches and leave a single tall stem anchor"],
          "answer": 2
        },
        {
          "question": "How does correct top pruning mechanically alter a soft herb's structure to make it twice as productive?",
          "options": ["It forces it to grow two new branches from the sides, making it bushier", "It triggers the immediate development of underground storage tubers", "It slows down its water consumption rate so it never wilts flat", "It locks the waxy cuticle layers to stop moisture from escaping"],
          "answer": 0
        }
      ],
      "advanced": [
        {
          "question": "What happens to a soft herb's root ball if it remains trapped in a small, store-bought plastic pot for too long?",
          "options": ["It naturally dissolves to store energy in underground rhizome batteries.", "It gets 'strangled' and takes on the shape of the pot, causing the plant to stop growing.", "It splits into multiple natural clumps that can be pulled apart effortlessly.", "It forms a loose radial web that pushes the entire stem out of the soil line."],
          "answer": 1
        },
        {
          "question": "When moving a soft herb out of its tiny original pot, what kind of new container shape is ideal?",
          "options": ["A deep, narrow glass cylinder that blocks light from the root ball.", "An open wire mesh basket with no horizontal side support layers.", "A wider pot rather than a deep one, allowing room to spread", "An enclosed miniature box container that restricts root expansion paths"],
          "answer": 2
        },
        {
          "question": "What manual action should you perform on an air-purifying herb's root ball during an advanced repotting operation to wake them up?",
          "options": ["Gently tickle or loosen the outer roots", "Wash the root system completely under a high-pressure stream", "Slice the root ball cleanly in half with a heavy serrated saw", "Let the raw roots dry in direct noon sunlight for two days to callus"],
          "answer": 0
        },
        {
          "question": "What composition makes up the fresh, airy soil required to give your repotted soft herb the fuel for high-energy production?",
          "options": ["Dense river clay mats mixed with heavy organic compost layers", "Pure fine beach silt with zero macro-porosity elements", "Dry coarse sand grit completely devoid of any organic matter", "A rich, loamy soil mix with lots of peat and perlite that lets excess water escape"],
          "answer": 3
        },
        {
          "question": "To execute 'The Infinite Harvest' water propagation technique successfully, what should you do with a healthy stem?",
          "options": ["Coat the terminal growing tip in heavy synthetic leaf shiner chemicals.", "Snip a healthy stem, strip the bottom leaves, and pop it in water.", "Submerge the entire foliage canopy underwater inside a sealed jar for a week.", "Let the cut stem dry out for a full month until a hard scab callus forms."],
          "answer": 1
        },
        {
          "question": "In game terms, how does your app describe a water-propagated stem cutting once it sprouts new roots in just a week?",
          "options": ["An instant Item Drop bypass shortcut to unlock the next level screen.", "A localized guttation crisis anchor zone for the herb garden tray.", "Like a 'save point' in a game—now you have a backup plant ready to go!", "An active bio-filter engine that doubles the essential oil production."],
          "answer": 2
        },
        {
          "question": "What is the recommended length of a top cutting when propagating an advanced soft herb like Mint?",
          "options": ["About 4 inches long.", "Exactly twelve inches long.", "No more than one centimeter.", "At least two full feet long."],
          "answer": 0
        },
        {
          "question": "Where exactly do new root nubs and roots sprout from on an advanced herb stem cutting?",
          "options": ["From the very tip of the highest leaf blades.", "Along the smooth, hairless internode spaces.", "Out of old, crispy decayed bottom leaf tissues.", "From the node, which is the leaf junction point."],
          "answer": 3
        },
        {
          "question": "What seasonal title describes an herb's behavior when it experiences too much heat and tries to grow flowers?",
          "options": ["The Emergency Mode Phase", "The 'Bolting' Alert", "The Basal Sulk State", "The Guttation Crisis Cycle"],
          "answer": 1
        },
        {
          "question": "What happens to a soft herb's growth and flavor profile once it successfully bolts and produces flowers?",
          "options": ["Its leaves double their sweetness and growth speed increases.", "It transitions into a permanent, highly productive climbing vine.", "Its leaves become bitter and the plant stops growing.", "It releases white sunscreen farina to shield its upper blades."],
          "answer": 2
        },
        {
          "question": "What simple advanced grooming technique 'tricks' a bolting herb into staying young and delicious for much longer?",
          "options": ["Pinch off those flower buds immediately.", "Apply full-strength liquid nitrogen drops to the stem base.", "Move the pot into a dark room away from any window sun.", "Give the foliage a heavy weekly wash with harsh chemicals."],
          "answer": 0
        },
        {
          "question": "According to the app graphic, how can a bolting stalk be cleanly removed from an advanced soft herb container?",
          "options": ["Using an uncleaned heated iron razor blade tool.", "Chopping the main stem down to the soil line with large shears.", "Squeezing the base of the pot until the stalk snaps off.", "Pinching it off with your fingernails."],
          "answer": 3
        }
      ]
    },



    "Microgreen": {
      "beginner": [
        {
          "question": "Unlike other herbs, how do microgreens prefer to be sown during the initial seeding stage?",
          "options": ["Sown with wide, isolated spacing between individual seeds", "They love a crowd; we sow them thick and fast to create a dense carpet", "Buried five inches deep under a heavy organic clay mat foundation", "Sown exclusively during the cold, dark winter rest phase"],
          "answer": 1
        },
        {
          "question": "Why do young microgreens thrive without needing deep soil beds?",
          "options": ["They rely entirely on aerial roots to grip nearby support pillars", "They redirect their cellular structure into thick underground rhizomes", "Because they are harvested so young, a shallow bed or grow mat is all they need", "They grow at a very slow pace and do not develop true root hairs"],
          "answer": 2
        },
        {
          "question": "What simple alternative growing substrates are sufficient to safely anchor tiny microgreen roots?",
          "options": ["A shallow bed of fine peat or a simple grow mat", "A dense, rich loamy compost matrix packed with heavy gravel", "A loose mixture of chunky pine bark and non-porous river silt", "Pure synthetic gel mediums containing high-intensity liquid nitrogen"],
          "answer": 0
        },
        {
          "question": "What critical growth phase is triggered during the first 3 days by completely depriving the sprouts of light?",
          "options": ["The Guttation Crisis Cycle", "The Blackout Phase", "The Advanced Pruning Stage", "The Apical Splitting Interval"],
          "answer": 1
        },
        {
          "question": "What is the primary physiological purpose of forcing microgreen sprouts to grow temporarily in total darkness?",
          "options": ["To prevent white powdery mildew mold from touching the seed casings", "To encourage the root ball to form a solid, crowded circle map", "To force the sprouts to stretch tall and develop strong stems", "To trigger the immediate production of protective waxy leaf cuticles"],
          "answer": 2
        },
        {
          "question": "Once microgreens develop their very first leaves, what environmental asset do they crave?",
          "options": ["Intense light", "Complete, undisturbed pitch-black shadow coverage", "A dark windowless bathroom corner away from solar energy", "Thick, steamy greenhouse humidity with zero air movement"],
          "answer": 0
        },
        {
          "question": "How many hours of brightness do pale microgreen stems need daily to turn into a nutrient-dense superfood?",
          "options": ["A maximum of thirty minutes of soft morning sun exposure", "Exactly twenty-four hours of non-stop high-temperature heat", "Around 3 to 4 weeks of dim fluorescent ambient shadow", "12 to 16 hours of brightness"],
          "answer": 3
        },
        {
          "question": "Because microgreens grow so close together in a dense carpet, what atmospheric condition is critical?",
          "options": ["Stagnant air currents that preserve moisture pools", "Excellent airflow to keep them breezy", "Freezing cold, windy winter draft arrays", "A thick layer of household dust to shield the leaves"],
          "answer": 0
        },
        {
          "question": "What hazardous environmental penalty occurs if microgreens are left in damp, stagnant air?",
          "options": ["The plant will quickly split into multiple lateral runner pups", "The stems turn woody and bitter within forty-eight hours", "Damp, stagnant air leads to mold", "The roots will automatically melt from the bottom up"],
          "answer": 2
        },
        {
          "question": "What is the cardinal rule when applying a 'Bottom Soak' drink to your fresh microgreen carpet?",
          "options": ["Mist the upper leaf surfaces with heavy spray bottles hourly", "Drench the foliage using a high-pressure watering can from above", "Never water from above—it crushes the delicate stems", "Apply exactly three drops of liquid fertilizer over the neck daily"],
          "answer": 2
        },
        {
          "question": "Why is watering microgreens from above considered a dangerous care mistake?",
          "options": ["It washes away the protective epicuticular farina sunscreen", "It crushes the delicate stems", "It forces the plant to bolt and produce bitter flowers instantly", "It causes the shallow grow mat to expand and suffocate the roots"],
          "answer": 1
        },
        {
          "question": "How should you utilize a nearby fan tool to keep your microgreen carpet fresh?",
          "options": ["Set it to blow hot, high-speed air directly into the base mud layer", "Keep a fan nearby to maintain good circulation and prevent stagnant mist", "Turn it off completely so the relative room humidity locks at 100%", "Run it exclusively at midnight to assist cellular node division"],
          "answer": 1
        }
      ],
      "intermediate": [
        {
          "question": "When moving microgreens from the 'Blackout' phase to the 'Light' phase, what metabolic process begins immediately?",
          "options": ["The plants stop growing and enter winter rest", "They start producing chlorophyll to turn green", "The roots reverse direction to push up from the mat", "They double their thickness to absorb stagnant mist"],
          "answer": 1
        },
        {
          "question": "What is the correct protocol for intermediate bottom watering to keep crowded stems completely dry?",
          "options": ["Let the tray sit in an inch of water for 10 minutes", "Submerge the entire foliage array under a running tap faucet", "Spray concentrated mineral fluids directly on the upper leaf blades", "Leave the container sitting in a flooded basin for a full week stretch"],
          "answer": 0
        },
        {
          "question": "What destructive mass fungal rot is prevented by ensuring crowded microgreen stems remain dry during watering?",
          "options": ["Downy Mildew", "Root Rot Cellular Bleeding", "Damping Off", "Apical Bolt Decay"],
          "answer": 2
        },
        {
          "question": "Microgreens are born with their own internal lunchbox! Where should a weak nutrient mist boost be precisely directed on final days?",
          "options": ["Sprayed evenly over the upper foliage canopy layers", "Directed only to the soil or mat, not to the leaves", "Injected straight into the main central stem line", "Coated heavily on the inner rim of the plastic container pot"],
          "answer": 1
        },
        {
          "question": "If you look through a magnifying glass and see a fine white 'fuzz' on the roots, what does this indicate?",
          "options": ["The crop has been infected by spreading mass fungal rot", "A clear indicator that the grow mat is too cold", "Those are just root hairs—the plant is healthy!", "The seeds were contaminated by bad tray bacteria"],
          "answer": 2
        },
        {
          "question": "If a magnifying glass reveals slimy, grey webs across the stems, what troubleshooting action must be executed next time?",
          "options": ["Increase fan speed and water less next time", "Apply full-strength liquid seaweed fertilizer drops immediately", "Move the setup into total pitch-black darkness for three days", "Spray a highly concentrated salt solution over the leaves hourly"],
          "answer": 0
        },
        {
          "question": "What core rule governs the final intermediate pruning stage of an entire carpet of greens?",
          "options": ["Trim only the outer edges weekly to allow the center to branch out", "The first cut is the last cut—they don't grow back like regular herbs", "Slice the individual leaves horizontally using a heated iron blade", "Prune the central root ball Mass in half one day after first leaves"],
          "answer": 1
        },
        {
          "question": "When exactly should you harvest the whole tray of microgreens to achieve peak nutrient levels and best flavor?",
          "options": ["As soon as the seeds are sown thick in the shallow bed", "Exactly 10 days before the blackout countdown concludes", "Three weeks after the stems stretch and turn pale yellow", "Once they have their first two leaves, eat them immediately"],
          "answer": 3
        },
        {
          "question": "Why is constant airflow described as an intermediate microgreen's absolute best friend?",
          "options": ["It insulates the delicate waxy cuticle against low light shock", "It keeps them dry and prevents 'Damp-Off' from killing the whole tray", "It forces the sprouts to double their essential oil production fast", "It lowers the temperature of the peaty compost bed by thirty degrees"],
          "answer": 1
        },
        {
          "question": "After the final harvest is complete, what must be done to the spent mat and soil tray to prepare for the next batch?",
          "options": ["Leave the old roots in the pot to act as natural fertilizer fuel", "Soak the tray in pure liquid nitrogen for exactly forty-eight hours", "Clean your tray thoroughly to prevent bacteria, add fresh soil, and sow a new batch", "Bury the plastic container three inches deep under loose sand layers"],
          "answer": 2
        },
        {
          "question": "What liquid element can be utilized as a tiny boost dose for the finish line on final days?",
          "options": ["A very weak solution of liquid kelp", "Concentrated tap chemical streams packed with chlorine", "Boiling mineral tea mixtures poured directly over leaves", "Pure synthetic leaf shiner compounds applied with a microfiber cloth"],
          "answer": 0
        },
        {
          "question": "What visual behavior is shown by intermediate microgreen sprouts during their 3 days training in the dark?",
          "options": ["The leaves change their color spectrum to a deep purple shade", "They stop absorbing any liquid moisture and enter a permanent sulk", "The root ball shrinks down to half its original density size", "The roots and sprouts are actively stretching tall to find the light"],
          "answer": 3
        }
      ],
      "advanced": [
        {
          "question": "What is the continuous planting technique called where you start a new tray of microgreen seeds every 7 days to ensure a non-stop harvest?",
          "options": ["Blackout Layering", "Successive Sowing", "Clump Splitting", "Hydroponic Cascading"],
          "answer": 1
        },
        {
          "question": "Why do fast-growing microgreens never require a larger container or traditional repotting?",
          "options": ["They absorb their own root mass at the end of the growth cycle", "They grow so fast that they get replaced instead of getting older", "Their root density automatically stays at zero percent maximum capacity", "They release seasonal growth inhibitors to freeze stem extension"],
          "answer": 1
        },
        {
          "question": "Which special type of microgreen has a second life and can grow back for a second harvest after being cut?",
          "options": ["Aromatic Basil Shoots", "Pea Shoots", "Waxy Aloe Microgreens", "Standard Soft Herb Mixes"],
        "answer": 1
        },
        {
          "question": "Where exactly should you make the harvest cut if you want a regrowable microgreen to successfully sprout a second yield?",
          "options": ["Precisely at the soil line beneath the root mat base", "Exactly 5 inches above the highest vertical node leaf", "Just above its lowest leaf", "Directly through the center of the underground seed casing"],
          "answer": 2
        },
        {
          "question": "For standard, non-regrowable microgreens, what should you do with the remaining roots after harvesting the leaves?",
          "options": ["Leave them in the tray to sprout secondary lateral runners", "Boil them inside the pot container to sterilize the old soil", "Put our roots in the compost to feed the next generation", "Dry them in the direct sun for two days to form a hard callus"],
          "answer": 2
        },
        {
          "question": "What phrase does the advanced seasonal adaptation lesson use to describe crowded, hot microgreen root conditions?",
          "options": ["Total Silence Phase", "Emergency Mode Sulking", "I hate 'sweaty' feet!", "Drowning in a swamp"],
          "answer": 2
        },
        {
          "question": "If microgreens get too hot, crowded, and humid, what destructive disease are they likely to contract?",
          "options": ["Downy Mildew", "Root Rot Bleeding", "Damping off (mold)", "Apical Stunt Burn"],
          "answer": 2
        },
        {
          "question": "What two practical environmental adjustments keep the air moving to prevent mold in your microgreen trays?",
          "options": ["Keep a window open or use a small fan", "Misting the leaves heavily or sealing the tray lid tight", "Applying full-strength liquid fertilizer drops or heating pads", "Lowering room light field exposure or using deep soil beds"],
          "answer": 0
        },
        {
          "question": "What temperature condition must be paired with bright, filtered light to keep your microgreens crunchy?",
          "options": ["A high-temperature steaming greenhouse atmosphere", "A cool, steady indoor temperature", "A freezing cold outdoor winter draft current", "Fluctuating thermal cycles that shift every hour"],
          "answer": 1
        },
        {
          "question": "According to the advanced evolution panel, what does a crossed-out checkmark symbol indicate on a plant profile?",
          "options": ["The plant requires a 3-day blackout countdown", "The root system can be divided for more plants", "No regrowth possible", "The tray is currently bacteria-free and working at 100%"],
          "answer": 2
        },
        {
          "question": "When examining a regrowable microgreen stalk closely, what measurement is highlighted for the cut zone above the branch junction?",
          "options": ["Exactly 1cm", "Roughly 5 inches", "A minimum of 2 inches", "No more than one millimeter"],
          "answer": 0
        },
        {
          "question": "What is the primary function of successive sowing when managing multiple kitchen window trays?",
          "options": ["It tricks the plants into staying young and delicious without light", "By the time you eat the first tray, the next one is already rising", "It forces the waxy waterproof cuticles to expand horizontally", "It allows the roots to breathe better without any drainage holes"],
          "answer": 1
        }
      ],
    }
  };

  /// Dynamic Tier Filtering Method Core
  static List<Map<String, dynamic>> getQuestionsForStage(String plantType, int stage) {
    // Standardize category lookup string
    String lookupKey = plantType;
    if (lookupKey == "Herbs" || lookupKey == "Herb" || lookupKey == "Betel Leaf") {
      lookupKey = "Soft Herb";
    } else if (lookupKey == "Golden Barrel" || lookupKey == "Oldman Cactus" || lookupKey == "Bunny Ear Cactus" || lookupKey == "Star Cactus") {
      lookupKey = "Cacti";
    } else if (lookupKey == "Aloe Vera") {
      lookupKey = "Succulent";
    } else if (lookupKey == "Croton" || lookupKey == "Sago Palm") {
      lookupKey = "Slow Grower";
    }

    // Determine target tier difficulty dynamically
    String tier = "beginner";
    if (stage >= 4 && stage <= 7) {
      tier = "intermediate";
    } else if (stage >= 8) {
      tier = "advanced";
    }

    // Fallback securely to backup categories to prevent null pointer exceptions
    var categoryPool = tieredQuizBank[lookupKey] ?? tieredQuizBank["Cacti"]!;
    return List.from(categoryPool[tier] ?? categoryPool["beginner"]!);
  }
}