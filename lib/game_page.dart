import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class GamePage extends StatefulWidget {
  final int playerCount;
  final int spyCount;
  final List<String> selectedCategories;

  const GamePage({
    super.key,
    required this.playerCount,
    required this.spyCount,
    required this.selectedCategories,
  });

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage>
    with SingleTickerProviderStateMixin {
  List<bool> isSpyList = [];
  int currentPlayerIndex = 0;
  String selectedWord = '';
  bool isRevealed = false;
  bool showGameStart = false;
  bool isLoaded = false;
  bool _shouldAdvancePlayer = false;

  late AnimationController _flipController;
  late Animation<double> _flipAnimation;

  @override
  void initState() {
    super.initState();

    _flipController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _flipAnimation = CurvedAnimation(
      parent: _flipController,
      curve: Curves.easeInOut,
    );

    _flipController.addListener(() => setState(() {}));

    _flipController.addStatusListener((status) {
      if (status == AnimationStatus.dismissed && _shouldAdvancePlayer) {
        _shouldAdvancePlayer = false;
        setState(() {
          isRevealed = false;
          currentPlayerIndex++;
        });
      }
    });

    _initializeGame();
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  Future<void> _initializeGame() async {
    try {
      // Assign and shuffle roles
      List<bool> roles = List.generate(
        widget.playerCount,
        (i) => i < widget.spyCount,
      )..shuffle(Random());
      isSpyList = roles;

      // Load words — try multiple asset paths
      Map<String, dynamic> data = {};
      final paths = ['assets/data/words.json', 'lib/assets/data/words.json'];

      for (final path in paths) {
        try {
          final String raw = await rootBundle.loadString(path);
          data = json.decode(raw) as Map<String, dynamic>;
          break;
        } catch (_) {
          continue;
        }
      }

      const categoryMap = {
        'CARS': 'cars',
        'FOOTBALL PLAYERS': 'players',
        'FOOD': 'food',
        'FUNNY PACK': 'funny',
        'SUMMER': 'summer',
        'GAMES': 'games',
        'PEOPLE': 'people',
      };

      final List<String> pool = [];
      for (final cat in widget.selectedCategories) {
        final key = categoryMap[cat];
        if (key != null && data.containsKey(key)) {
          pool.addAll((data[key] as List).map((e) => e.toString()));
        }
      }

      selectedWord = pool.isNotEmpty
          ? pool[Random().nextInt(pool.length)]
          : 'MYSTERY';
    } catch (e) {
      // Fallback — never get stuck
      if (isSpyList.isEmpty) {
        isSpyList = List.generate(
          widget.playerCount,
          (i) => i < widget.spyCount,
        )..shuffle(Random());
      }
      selectedWord = 'MYSTERY';
    }

    setState(() => isLoaded = true);
  }

  void _onCardTap() {
    if (_flipController.isAnimating) return;

    if (!isRevealed) {
      _flipController.forward();
      setState(() => isRevealed = true);
    } else {
      if (currentPlayerIndex < widget.playerCount - 1) {
        _shouldAdvancePlayer = true;
        _flipController.reverse();
      } else {
        setState(() => showGameStart = true);
      }
    }
  }

  double get _angle => _flipAnimation.value * pi;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final double height = MediaQuery.sizeOf(context).height;

    if (!isLoaded) {
      return const Scaffold(
        backgroundColor: Color(0xff161616),
        body: Center(
          child: CircularProgressIndicator(color: Color(0xffFF6039)),
        ),
      );
    }

    if (showGameStart) {
      return _buildGameStartScreen(width, height);
    }

    final bool showBack = _angle >= pi / 2;
    final bool isSpy = isSpyList.isNotEmpty && isSpyList[currentPlayerIndex];

    // Perspective 3D transform
    final Matrix4 transform = Matrix4.identity()
      ..setEntry(3, 2, 0.001)
      ..rotateY(_angle);

    return Scaffold(
      backgroundColor: const Color(0xff161616),
      body: SafeArea(
        child: IgnorePointer(
          ignoring: _flipController.isAnimating,
          child: Column(
            children: [
              SizedBox(height: height * 0.1),
              Text(
                'PLAYER N°${currentPlayerIndex + 1}',
                style: GoogleFonts.leagueGothic(
                  fontSize: width * 0.12,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
              SizedBox(height: height * 0.05),
              Expanded(
                child: Center(
                  child: GestureDetector(
                    onTap: _onCardTap,
                    child: Transform(
                      transform: transform,
                      alignment: Alignment.center,
                      child: Container(
                        width: width * 0.75,
                        height: height * 0.55,
                        decoration: BoxDecoration(
                          color: showBack && isSpy
                              ? const Color(0xff2C2F36)
                              : const Color(0xff85888F),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: showBack
                                ? (isSpy
                                      ? const Color(0xffFF6039)
                                      : Colors.white.withOpacity(0.6))
                                : Colors.black.withOpacity(0.4),
                            width: showBack ? 2.0 : 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: showBack
                                  ? (isSpy
                                        ? const Color(
                                            0xffFF6039,
                                          ).withOpacity(0.5)
                                        : Colors.white.withOpacity(0.4))
                                  : Colors.black.withOpacity(0.4),
                              blurRadius: showBack ? 35 : 25,
                              spreadRadius: showBack ? 10 : 4,
                            ),
                          ],
                        ),
                        child: showBack
                            ? Transform(
                                alignment: Alignment.center,
                                transform: Matrix4.identity()..rotateY(pi),
                                child: _buildRevealedSide(width, isSpy),
                              )
                            : _buildHiddenSide(width),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: height * 0.03),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: Text(
                  isRevealed
                      ? '< click to swap and give it to next personne >'
                      : '< please click to see your role >',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.leagueGothic(
                    fontSize: width * 0.055,
                    color: Colors.white54,
                  ),
                ),
              ),
              SizedBox(height: height * 0.05),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHiddenSide(double width) {
    return Center(
      child: Icon(
        Icons.visibility_rounded,
        size: width * 0.35,
        color: Colors.white,
      ),
    );
  }

  Widget _buildRevealedSide(double width, bool isSpy) {
    if (isSpy) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: width * 0.42,
            height: width * 0.42,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xffFF6039), width: 2.5),
              color: const Color(0xff2C2F36),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xffFF6039).withOpacity(0.4),
                  blurRadius: 18,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/images/spy_logo.png',
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(height: width * 0.06),
          Text(
            'you are the spy',
            style: GoogleFonts.leagueGothic(
              fontSize: width * 0.1,
              color: Colors.white,
              letterSpacing: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      );
    } else {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.06),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'the word is :',
              style: GoogleFonts.leagueGothic(
                fontSize: width * 0.09,
                color: Colors.white70,
                letterSpacing: 2,
              ),
            ),
            SizedBox(height: width * 0.05),
            Text(
              '"$selectedWord"',
              style: GoogleFonts.leagueGothic(
                fontSize: width * 0.13,
                color: Colors.white,
                letterSpacing: 2,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }
  }

  Widget _buildGameStartScreen(double width, double height) {
    return Scaffold(
      backgroundColor: const Color(0xff161616),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: width * 0.4,
              height: width * 0.4,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xffFF6039), width: 3),
                color: const Color(0xff2C2F36),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xffFF6039).withOpacity(0.4),
                    blurRadius: 30,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/spy_logo.png',
                  fit: BoxFit.contain,
                ),
              ),
            ),
            SizedBox(height: height * 0.05),
            Text(
              'GAME STARTED!',
              style: GoogleFonts.leagueGothic(
                fontSize: width * 0.13,
                color: Colors.white,
                letterSpacing: 3,
              ),
            ),
            SizedBox(height: height * 0.015),
            Text(
              '${widget.playerCount} players  •  ${widget.spyCount} spy',
              style: GoogleFonts.leagueGothic(
                fontSize: width * 0.065,
                color: const Color(0xffFF6039),
                letterSpacing: 1.5,
              ),
            ),
            SizedBox(height: height * 0.06),
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: width * 0.7,
                height: height * 0.08,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: Text(
                    'BACK TO HOME',
                    style: GoogleFonts.leagueGothic(
                      fontSize: width * 0.08,
                      color: Colors.black,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
