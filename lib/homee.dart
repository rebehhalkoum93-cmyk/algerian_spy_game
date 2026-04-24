import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:spy_dz/category.dart';
import 'package:spy_dz/comps/category_cart.dart';
import 'package:spy_dz/comps/player_cart.dart';
import 'package:spy_dz/comps/start.dart';
import 'package:spy_dz/game_page.dart';

class Homee extends StatefulWidget {
  const Homee({super.key});

  @override
  State<Homee> createState() => _HomeeState();
}

class _HomeeState extends State<Homee> {
  int playerCount = 3;
  int spyCount = 1;

  List<String> categories = [
    'CARS',
    'FOOTBALL PLAYERS',
    'FOOD',
    'FUNNY PACK',
    'SUMMER',
    'GAMES',
    'PEOPLE',
  ];
  List<bool> selectedCategories = [true, true, true, true, true, true, true];

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      backgroundColor: Color(0xff161616),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: height * 0.03),
              // "WELCOME TO" text
              Text(
                'WELCOME TO',
                style: GoogleFonts.leagueGothic(
                  fontSize: width * 0.08,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: height * 0.02),
              // Logo with DAWER and WROUH
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // DAWER text
                  Text(
                    'DAWER',
                    style: GoogleFonts.leagueGothic(
                      fontSize: width * 0.08,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: width * 0.04),
                  // Logo in circular container with orange border
                  Container(
                    height: width * 0.3,
                    width: width * 0.3,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Color(0xff85888F), width: 3),
                      color: Color(0xff2C2F36),
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/spy_logo.png',
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stack) {
                          return Center(
                            child: Text(
                              error.toString(),
                              style: TextStyle(color: Colors.red, fontSize: 8),
                              textAlign: TextAlign.center,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.04),
                  // WROUH text
                  Text(
                    'WROUH',
                    style: GoogleFonts.leagueGothic(
                      fontSize: width * 0.08,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.03),
              // Cards row: Category + Players/Imposters
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category card
                    GestureDetector(
                      onTap: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Category(
                              categories: categories,
                              selectedCategories: selectedCategories,
                            ),
                          ),
                        );
                        if (result != null && result is Map) {
                          setState(() {
                            categories = List<String>.from(
                              result['categories'],
                            );
                            selectedCategories = List<bool>.from(
                              result['selectedCategories'],
                            );
                          });
                        }
                      },
                      child: CategoryCart(width: width, height: height),
                    ),

                    SizedBox(width: width * 0.03),
                    // Players + Imposters column
                    Column(
                      children: [
                        PlayerCart(
                          width: width,
                          height: height,
                          color1: const Color(0xff2C2F36),
                          color2: const Color(0xff85888F),
                          text: 'PLAYERS',
                          value: playerCount,
                          onChanged: (newValue) {
                            setState(() {
                              playerCount = newValue;
                              // Enforce max spies
                              int maxSpies = (playerCount / 2).floor();
                              if (spyCount > maxSpies) {
                                spyCount = maxSpies;
                              }
                            });
                          },
                        ),
                        SizedBox(height: height * 0.01),
                        PlayerCart(
                          width: width,
                          height: height,
                          color1: const Color(0xff85888F),
                          color2: const Color(0xff2C2F36),
                          text: 'IMPOSTER',
                          value: spyCount,
                          maxValue: (playerCount / 2).floor(),
                          onChanged: (newValue) {
                            setState(() {
                              spyCount = newValue;
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Start button
              Start(
                width: width,
                height: height,
                onTap: () {
                  // Ensure at least one category is selected
                  if (!selectedCategories.contains(true)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please select at least one category'),
                      ),
                    );
                    return;
                  }
                  if (playerCount < 3) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Minimum 3 players required'),
                      ),
                    );
                    return;
                  }

                  List<String> activeCategories = [];
                  for (int i = 0; i < categories.length; i++) {
                    if (selectedCategories[i]) {
                      activeCategories.add(categories[i]);
                    }
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GamePage(
                        playerCount: playerCount,
                        spyCount: spyCount,
                        selectedCategories: activeCategories,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
