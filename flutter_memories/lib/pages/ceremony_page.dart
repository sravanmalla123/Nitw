import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CeremonyPage extends StatefulWidget {
  const CeremonyPage({super.key});

  @override
  State<CeremonyPage> createState() => _CeremonyPageState();
}

class _CeremonyPageState extends State<CeremonyPage> {
  final PageController _pageController = PageController(viewportFraction: 0.8);
  double _currentPageValue = 0.0;

  // Ceremony milestone records
  final List<Map<String, dynamic>> _ceremonyData = [
    {
      "id": 1,
      "title": "Team Unity",
      "desc": "We gathered for a final group photo, celebrating our collective teamwork, support, and shared technical journey.",
      "icon": FontAwesomeIcons.users,
      "img": "assets/cermony1.jpg"
    },
    {
      "id": 2,
      "title": "Mentor's Guidance",
      "desc": "The respected faculty and mentors inspired us with key wisdom on future technologies, building professional networks, and career building.",
      "icon": FontAwesomeIcons.chalkboardUser,
      "img": "assets/cermony2.jpg"
    },
    {
      "id": 3,
      "title": "Project Presentations",
      "desc": "Demonstrating our coding projects, research findings, and innovations to the panel of judges marked our growth as developers.",
      "icon": FontAwesomeIcons.diagramProject,
      "img": "assets/cermony3.jpg"
    },
    {
      "id": 4,
      "title": "Certificates Awarded",
      "desc": "A moment of immense pride as certificates were distributed, certifying our learning, efforts, and successful completion.",
      "icon": FontAwesomeIcons.award,
      "img": "assets/cermony4.jpg"
    },
    {
      "id": 5,
      "title": "Farewell Moments",
      "desc": "Heartwarming goodbyes, signing diaries, taking pictures, and promising to stay connected across universities.",
      "icon": FontAwesomeIcons.solidHeart,
      "img": "assets/cermony5.jpg"
    },
    {
      "id": 6,
      "title": "Celebration & Smiles",
      "desc": "Ending our internship on a high note, filled with laughs, sweets, self-satisfaction, and infinite positive energy.",
      "icon": FontAwesomeIcons.faceGrinBeam,
      "img": "assets/cermony6.jpg"
    }
  ];

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPageValue = _pageController.page!;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isWide = screenWidth > 750;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // Custom Sleek App Bar
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Closing Ceremony',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Celebrating achievements & milestones',
                      style: GoogleFonts.outfit(
                        color: Colors.grey[500],
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 1. Swiper stack section
            SliverToBoxAdapter(
              child: SizedBox(
                height: 380,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _ceremonyData.length,
                  itemBuilder: (context, index) {
                    // Calculation of 3D Translation & Rotations
                    double value = _currentPageValue - index;
                    
                    // Clamping difference values
                    double translationX = -value * 250.0;
                    double rotationY = -value * 0.4;
                    double scale = 1 - (value.abs() * 0.15).clamp(0.0, 1.0);
                    double opacity = 1 - (value.abs() * 0.4).clamp(0.0, 1.0);

                    // Ensure front item matches top layering
                    bool isFront = value.abs() < 0.5;

                    return Transform(
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.0015)
                        ..translate(translationX)
                        ..rotateY(rotationY)
                        ..scale(scale),
                      alignment: Alignment.center,
                      child: Opacity(
                        opacity: opacity,
                        child: _buildSwiperCard(_ceremonyData[index], isFront),
                      ),
                    );
                  },
                ),
              ),
            ),

            // Section separator
            SliverPadding(
              padding: const EdgeInsets.only(top: 40, left: 24, right: 24, bottom: 15),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    const Icon(FontAwesomeIcons.photoFilm, color: Color(0xFFFFD369), size: 16),
                    const SizedBox(width: 10),
                    Text(
                      'Memory Ledger Timeline',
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

            // 2. Timeline Grid or List of items
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              sliver: SliverGrid(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isWide ? 2 : 1,
                  mainAxisSpacing: 25,
                  crossAxisSpacing: 25,
                  childAspectRatio: isWide ? 1.6 : 1.3,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final item = _ceremonyData[index];
                    return _buildTimelineItem(item);
                  },
                  childCount: _ceremonyData.length,
                ),
              ),
            ),

            // Extra space
            const SliverToBoxAdapter(child: SizedBox(height: 50)),
          ],
        ),
      ),
    );
  }

  // Individual Swiper Stack Card Widget
  Widget _buildSwiperCard(Map<String, dynamic> item, bool isFront) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1B2A).withOpacity(0.55),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: isFront ? const Color(0xFFFFD369).withOpacity(0.3) : Colors.white.withOpacity(0.06),
          width: isFront ? 1.5 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
          if (isFront)
            BoxShadow(
              color: const Color(0xFFFFD369).withOpacity(0.06),
              blurRadius: 20,
              spreadRadius: 2,
            )
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: Column(
          children: [
            // Image area with graceful error fallback
            Expanded(
              flex: 4,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    item["img"],
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF091D36), Color(0xFF0D284B)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Center(
                          child: Icon(
                            item["icon"],
                            color: const Color(0xFFFFD369),
                            size: 48,
                          ),
                        ),
                      );
                    },
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            
            // Text area
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item["title"],
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFFFD369),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: Text(
                        item["desc"],
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          color: Colors.grey[400],
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Timeline list view item
  Widget _buildTimelineItem(Map<String, dynamic> item) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0D1B2A).withOpacity(0.3),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Row(
          children: [
            // Fallback preview
            Container(
              width: 120,
              height: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF050E18), Color(0xFF0D1B2A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Icon(
                  item["icon"],
                  color: const Color(0xFFFFD369).withOpacity(0.8),
                  size: 30,
                ),
              ),
            ),
            
            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item["title"],
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFFFD369),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item["desc"],
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: Colors.grey[400],
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
