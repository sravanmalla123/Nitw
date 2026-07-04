import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class FriendsPage extends StatefulWidget {
  const FriendsPage({super.key});

  @override
  State<FriendsPage> createState() => _FriendsPageState();
}

class _FriendsPageState extends State<FriendsPage> {
  final PageController _wheelController = PageController(viewportFraction: 0.7);
  double _wheelPageValue = 0.0;

  // 8 Cylinder highlight slots
  final List<Map<String, dynamic>> _highlights = [
    { "title": "Hostel Fun", "icon": FontAwesomeIcons.hotel, "sub": "Laughter in corridors" },
    { "title": "Lab Sessions", "icon": FontAwesomeIcons.laptopCode, "sub": "Debugging together" },
    { "title": "Group Study", "icon": FontAwesomeIcons.bookOpen, "sub": "Solving issues" },
    { "title": "Canteen Meets", "icon": FontAwesomeIcons.coffee, "sub": "Tea & debates" },
    { "title": "Campus Walks", "icon": FontAwesomeIcons.walking, "sub": "Exploring Warangal" },
    { "title": "Sports Nights", "icon": FontAwesomeIcons.tableTennisPaddleBall, "sub": "Relieving pressure" },
    { "title": "Weekend Hikes", "icon": FontAwesomeIcons.mountain, "sub": "Scaling new peaks" },
    { "title": "Project Wrap-up", "icon": FontAwesomeIcons.flagCheckered, "sub": "We made it!" }
  ];

  // Icons used as fallbacks for the 21 grid items
  final List<IconData> _fallbackIcons = [
    FontAwesomeIcons.mugHot, FontAwesomeIcons.camera, FontAwesomeIcons.pizzaSlice,
    FontAwesomeIcons.userGroup, FontAwesomeIcons.faceGrinBeam, FontAwesomeIcons.gamepad,
    FontAwesomeIcons.heart, FontAwesomeIcons.graduationCap, FontAwesomeIcons.handsHelping,
    FontAwesomeIcons.comments, FontAwesomeIcons.music, FontAwesomeIcons.route,
    FontAwesomeIcons.campground, FontAwesomeIcons.iceCream, FontAwesomeIcons.utensils,
    FontAwesomeIcons.glassCheers, FontAwesomeIcons.umbrellaBeach, FontAwesomeIcons.photoFilm,
    FontAwesomeIcons.gift, FontAwesomeIcons.faceSmileWink, FontAwesomeIcons.faceLaughWink
  ];

  @override
  void initState() {
    super.initState();
    _wheelController.addListener(() {
      setState(() {
        _wheelPageValue = _wheelController.page!;
      });
    });
  }

  @override
  void dispose() {
    _wheelController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isWide = screenWidth > 800;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // Custom Header
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Friends Forever',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'A circle of bond built during 40 days at NIT Warangal',
                      style: GoogleFonts.outfit(
                        color: Colors.grey[500],
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 1. 3D Cylindrical Wheel PageView
            SliverToBoxAdapter(
              child: SizedBox(
                height: 250,
                child: PageView.builder(
                  controller: _wheelController,
                  itemCount: _highlights.length,
                  itemBuilder: (context, index) {
                    double value = _wheelPageValue - index;
                    
                    // 3D Cylinder geometry formula (rotates along cylinder wall)
                    double angle = value * 0.55; // Angle multiplier
                    double translateZ = -100 * value.abs(); // Pushes back items on the sides
                    double scale = 1.0 - (value.abs() * 0.15).clamp(0.0, 0.4);

                    return Transform(
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.002) // Perspective depth
                        ..rotateY(angle)
                        ..translate(0.0, 0.0, translateZ)
                        ..scale(scale),
                      alignment: Alignment.center,
                      child: _buildCylinderCard(_highlights[index]),
                    );
                  },
                ),
              ),
            ),

            // Category tag divider
            SliverPadding(
              padding: const EdgeInsets.only(top: 40, left: 24, right: 24, bottom: 20),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    const Icon(FontAwesomeIcons.userGroup, color: Color(0xFFFFD369), size: 16),
                    const SizedBox(width: 10),
                    Text(
                      'Friendship Moments (21)',
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 2. 21 Cards Grid
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              sliver: SliverGrid(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isWide ? 3 : (screenWidth > 550 ? 2 : 1),
                  mainAxisSpacing: 25,
                  crossAxisSpacing: 25,
                  childAspectRatio: 1.15,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final int momentNum = index + 1;
                    final IconData icon = _fallbackIcons[index % _fallbackIcons.length];
                    return _buildGridCard(momentNum, icon);
                  },
                  childCount: 21,
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 50)),
          ],
        ),
      ),
    );
  }

  // Cylindrical Card Widget
  Widget _buildCylinderCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1B2A).withOpacity(0.5),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            item["icon"],
            color: const Color(0xFFFFD369),
            size: 38,
          ),
          const SizedBox(height: 18),
          Text(
            item["title"],
            style: GoogleFonts.spaceGrotesk(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            item["sub"],
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 12,
              color: Colors.grey[400],
            ),
          ),
        ],
      ),
    );
  }

  // Grid Card with touch details click handling
  Widget _buildGridCard(int momentNum, IconData icon) {
    final String imagePath = 'assets/friends$momentNum.jpg';
    
    return GestureDetector(
      onTap: () => _openLightbox(momentNum, icon),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF0D1B2A).withOpacity(0.3),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Photo wrapper with fallback handler
              Expanded(
                flex: 3,
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF050E18), Color(0xFF0D1B2A)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          icon,
                          color: const Color(0xFFFFD369).withOpacity(0.8),
                          size: 36,
                        ),
                      ),
                    );
                  },
                ),
              ),
              
              // Text Content
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Friendship Moment $momentNum',
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFFFFD369),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Click to view details',
                        style: GoogleFonts.outfit(
                          fontSize: 11,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Details Lightbox Dialog with smooth scale animation
  void _openLightbox(int momentNum, IconData icon) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: TweenAnimationBuilder<double>(
            duration: const Duration(milliseconds: 300),
            tween: Tween(begin: 0.7, end: 1.0),
            curve: Curves.easeOutBack,
            builder: (context, scale, child) {
              return Transform.scale(
                scale: scale,
                child: child,
              );
            },
            child: Container(
              width: 500,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF07121C),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.white10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.6),
                    blurRadius: 40,
                    offset: const Offset(0, 15),
                  ),
                  BoxShadow(
                    color: const Color(0xFFFFD369).withOpacity(0.08),
                    blurRadius: 20,
                  )
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Friendship Moment $momentNum',
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFFFFD369),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(FontAwesomeIcons.xmark, color: Colors.grey),
                      )
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Image box
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      height: 250,
                      color: Colors.black26,
                      child: Image.asset(
                        'assets/friends$momentNum.jpg',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFF040A12), Color(0xFF0D1B2A)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    icon,
                                    color: const Color(0xFFFFD369),
                                    size: 55,
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'PHOTO OFFLINE',
                                    style: GoogleFonts.outfit(
                                      fontSize: 11,
                                      color: Colors.grey[500],
                                      letterSpacing: 2,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Description text
                  Text(
                    'A cherishable moment from the internship. We worked on modules, brainstormed problem solutions, and spent lunch discussions building relationships that connect universities across boundaries. Every photo details our shared history.',
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      color: Colors.grey[300],
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
