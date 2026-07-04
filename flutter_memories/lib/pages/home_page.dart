import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  // 3D Tilt coordinates
  double _rotateX = 0.0;
  double _rotateY = 0.0;
  
  // Animation controller to return to center smoothly
  late AnimationController _resetController;
  late Animation<double> _animationX;
  late Animation<double> _animationY;

  @override
  void initState() {
    super.initState();
    _resetController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _resetController.addListener(() {
      setState(() {
        _rotateX = _animationX.value;
        _rotateY = _animationY.value;
      });
    });
  }

  @override
  void dispose() {
    _resetController.dispose();
    super.dispose();
  }

  void _onHover(PointerEvent details, Size cardSize) {
    if (_resetController.isAnimating) _resetController.stop();

    // Calculate mouse position relative to card center
    final double centerX = cardSize.width / 2;
    final double centerY = cardSize.height / 2;

    // Norm coordinates (-1.0 to 1.0)
    final double relativeX = (details.localPosition.dx - centerX) / centerX;
    final double relativeY = (details.localPosition.dy - centerY) / centerY;

    setState(() {
      // Tilt amount (max 0.25 radians ~ 14 degrees)
      _rotateY = relativeX * 0.22;
      _rotateX = -relativeY * 0.22;
    });
  }

  void _resetCard() {
    _animationX = Tween<double>(begin: _rotateX, end: 0.0).animate(
      CurvedAnimation(parent: _resetController, curve: Curves.easeOut),
    );
    _animationY = Tween<double>(begin: _rotateY, end: 0.0).animate(
      CurvedAnimation(parent: _resetController, curve: Curves.easeOut),
    );
    _resetController.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double cardWidth = math.min(screenWidth(context) * 0.85, 750.0);
    final double cardHeight = 520.0;
    final Size cardSize = Size(cardWidth, cardHeight);

    return Scaffold(
      body: Stack(
        children: [
          // 1. Floating particles background
          Positioned.fill(
            child: CustomPaint(
              painter: ParticleBackgroundPainter(),
            ),
          ),
          
          // Glowing Ambient circles
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFFFD369).withOpacity(0.04),
                brightness: Brightness.dark,
              ),
            ),
          ),

          // 2. Central 3D Card
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
              child: MouseRegion(
                onHover: (event) => _onHover(event, cardSize),
                onExit: (_) => _resetCard(),
                child: Transform(
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.001) // perspective
                    ..rotateX(_rotateX)
                    ..rotateY(_rotateY),
                  alignment: FractionalOffset.center,
                  child: Container(
                    width: cardWidth,
                    height: cardHeight,
                    padding: const EdgeInsets.all(40),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D1B2A).withOpacity(0.4),
                      borderRadius: BorderRadius.circular(40),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.08),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.4),
                          blurRadius: 40,
                          offset: const Offset(0, 20),
                        ),
                        BoxShadow(
                          color: const Color(0xFFFFD369).withOpacity(0.08),
                          blurRadius: 30,
                          spreadRadius: -10,
                        )
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Dashboard Title
                        Text(
                          'NITW Internship',
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: screenSize.width > 600 ? 52 : 36,
                            fontWeight: FontWeight.w800,
                            foreground: Paint()
                              ..shader = const LinearGradient(
                                colors: [Colors.white, Color(0xFFFFEAA7), Color(0xFFFFD369)],
                              ).createShader(const Rect.fromLTWH(0.0, 0.0, 400.0, 70.0)),
                            letterSpacing: -1,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          '40 Days of Learning, Friends & Memories',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.outfit(
                            color: Colors.grey[400],
                            fontSize: screenSize.width > 600 ? 15 : 12,
                            fontWeight: FontWeight.w300,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 50),

                        // Stats indicators in Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildStatBox('40', 'Days Spent'),
                            Container(width: 1, height: 40, color: Colors.white10),
                            _buildStatBox('21', 'Friends Grid'),
                            Container(width: 1, height: 40, color: Colors.white10),
                            _buildStatBox('25', 'Nature Views'),
                          ],
                        ),

                        const SizedBox(height: 55),

                        // Friendly message card
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 25),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.02),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.05),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                FontAwesomeIcons.bookOpenReader,
                                color: Color(0xFFFFD369),
                                size: 18,
                              ),
                              const SizedBox(width: 15),
                              Flexible(
                                child: Text(
                                  'Explore Ceremony, Friends and Nature tabs below.',
                                  style: GoogleFonts.outfit(
                                    fontSize: 14,
                                    color: Colors.grey[300],
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  double screenWidth(BuildContext context) => MediaQuery.of(context).size.width;

  Widget _buildStatBox(String count, String label) {
    return Column(
      children: [
        Text(
          count,
          style: GoogleFonts.spaceGrotesk(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: const Color(0xFFFFD369),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.outfit(
            fontSize: 12,
            color: Colors.grey[500],
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}

// Custom Painter for moving particle stars background in Flutter
class ParticleBackgroundPainter extends CustomPainter {
  final List<Offset> points = List.generate(
    40,
    (index) => Offset(
      math.Random().nextDouble(),
      math.Random().nextDouble(),
    ),
  );

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFFD369).withOpacity(0.12)
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    for (var point in points) {
      final double x = point.dx * size.width;
      final double y = point.dy * size.height;
      final double radius = math.Random().nextDouble() * 2.5 + 0.5;

      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
