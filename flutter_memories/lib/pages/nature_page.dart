import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class NaturePage extends StatefulWidget {
  const NaturePage({super.key});

  @override
  State<NaturePage> createState() => _NaturePageState();
}

class _NaturePageState extends State<NaturePage> with SingleTickerProviderStateMixin {
  String _activeFilter = 'all';
  bool _isPlayingMusic = false;
  late AnimationController _visualizerController;

  // Nature memories data matching web data
  final List<Map<String, dynamic>> _natureData = [
    { "id": 1, "title": "Morning Calm", "desc": "Sunrise filled the hostel yard with silent peace.", "cat": "skies", "icon": FontAwesomeIcons.sun, "height": 180.0 },
    { "id": 2, "title": "Green Path", "desc": "Walking through dense green arches refreshed our mind.", "cat": "greenery", "icon": FontAwesomeIcons.tree, "height": 260.0 },
    { "id": 3, "title": "Freedom Sky", "desc": "Open skies showing endless freedom above the campus.", "cat": "skies", "icon": FontAwesomeIcons.cloud, "height": 200.0 },
    { "id": 4, "title": "Golden Evening", "desc": "Golden rays touching the academic blocks at twilight.", "cat": "skies", "icon": FontAwesomeIcons.cloudSun, "height": 240.0 },
    { "id": 5, "title": "Silent Trees", "desc": "Old banyan trees standing silent, observing generations.", "cat": "greenery", "icon": FontAwesomeIcons.spa, "height": 210.0 },
    { "id": 6, "title": "Fresh Air", "desc": "Every breath felt fresh, away from city stress.", "cat": "greenery", "icon": FontAwesomeIcons.wind, "height": 190.0 },
    { "id": 7, "title": "Healing Walk", "desc": "Internship pressure faded away step by step on the track.", "cat": "trails", "icon": FontAwesomeIcons.shoePrints, "height": 230.0 },
    { "id": 8, "title": "Green Escape", "desc": "Vibrant bushes and botanical lawns offering quiet breaks.", "cat": "greenery", "icon": FontAwesomeIcons.leaf, "height": 250.0 },
    { "id": 9, "title": "Quiet Corners", "desc": "Shaded stone benches hosting deep group debates.", "cat": "trails", "icon": FontAwesomeIcons.chair, "height": 180.0 },
    { "id": 10, "title": "Peaceful Sunset", "desc": "Sunset painted clouds in bright pinks and purples.", "cat": "skies", "icon": FontAwesomeIcons.moon, "height": 260.0 },
    { "id": 11, "title": "Natural Beauty", "desc": "Wild forest blooms showing pure, untouched aesthetics.", "cat": "greenery", "icon": FontAwesomeIcons.seedling, "height": 220.0 },
    { "id": 12, "title": "Soft Light", "desc": "Morning fog sorting golden sun rays between leaves.", "cat": "skies", "icon": FontAwesomeIcons.sun, "height": 200.0 },
    { "id": 13, "title": "Clear Thoughts", "desc": "Looking at broad green horizons brought technical clarity.", "cat": "trails", "icon": FontAwesomeIcons.brain, "height": 240.0 },
    { "id": 14, "title": "Green Therapy", "desc": "Scientific evidence proves trees heal mental fatigue.", "cat": "greenery", "icon": FontAwesomeIcons.heart, "height": 210.0 },
    { "id": 15, "title": "Fresh Corners", "desc": "Morning drops resting on wet lawns near the labs.", "cat": "greenery", "icon": FontAwesomeIcons.droplet, "height": 190.0 },
    { "id": 16, "title": "Morning Walk", "desc": "Starting the day with positive vibes and fast pacing.", "cat": "trails", "icon": FontAwesomeIcons.personRunning, "height": 230.0 },
    { "id": 17, "title": "Nature Frames", "desc": "Interlocking branches forming natural geometric frames.", "cat": "greenery", "icon": FontAwesomeIcons.cropSimple, "height": 250.0 },
    { "id": 18, "title": "Peace Paths", "desc": "Pedestrian sidewalks covered in red fall leaves.", "cat": "trails", "icon": FontAwesomeIcons.road, "height": 180.0 },
    { "id": 19, "title": "Golden Hour", "desc": "Golden light transforming normal bricks into glowing monuments.", "cat": "skies", "icon": FontAwesomeIcons.hourglassHalf, "height": 240.0 },
    { "id": 20, "title": "Cool Evening", "desc": "Breeze bringing respite after a hot summer coding day.", "cat": "skies", "icon": FontAwesomeIcons.wind, "height": 210.0 },
    { "id": 21, "title": "Nature Vibes", "desc": "Birds singing sweet melodies in high canopy nests.", "cat": "greenery", "icon": FontAwesomeIcons.featherPointed, "height": 190.0 },
    { "id": 22, "title": "Silent Beauty", "desc": "Stunning colors needing no words, only appreciation.", "cat": "skies", "icon": FontAwesomeIcons.eye, "height": 230.0 },
    { "id": 23, "title": "Green Relax", "desc": "Recharging our battery on lawns under cool pine trees.", "cat": "greenery", "icon": FontAwesomeIcons.batteryHalf, "height": 250.0 },
    { "id": 24, "title": "Peace Moments", "desc": "Brief periods of digital detox, watching cloud shapes.", "cat": "skies", "icon": FontAwesomeIcons.faceSmile, "height": 180.0 },
    { "id": 25, "title": "Forever Memories", "desc": "These nature-filled sights will stay with us for life.", "cat": "trails", "icon": FontAwesomeIcons.clockRotateLeft, "height": 260.0 },
    { "id": 26, "title": "Evening Glow", "desc": "Splendid sunset paints the campus skies in warm shades.", "cat": "skies", "icon": FontAwesomeIcons.cloudSun, "height": 210.0 }
  ];

  @override
  void initState() {
    super.initState();
    _visualizerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
  }

  @override
  void dispose() {
    _visualizerController.dispose();
    super.dispose();
  }

  void _toggleMusic() {
    setState(() {
      _isPlayingMusic = !_isPlayingMusic;
      if (_isPlayingMusic) {
        _visualizerController.repeat();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: const Color(0xFF0D1B2A),
            behavior: SnackBarBehavior.floating,
            content: Row(
              children: [
                const Icon(FontAwesomeIcons.music, color: Color(0xFFFFD369), size: 16),
                const SizedBox(width: 12),
                Text(
                  'Playing ambient forest tracks...',
                  style: GoogleFonts.outfit(color: Colors.white, fontSize: 13),
                ),
              ],
            ),
          ),
        );
      } else {
        _visualizerController.stop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Filtered data list
    final List<Map<String, dynamic>> filteredList = _activeFilter == 'all'
        ? _natureData
        : _natureData.where((item) => item['cat'] == _activeFilter).toList();

    final double screenWidth = MediaQuery.of(context).size.width;
    final int columnCount = screenWidth > 900 ? 3 : (screenWidth > 550 ? 2 : 1);

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                // Header Title
                SliverPadding(
                  padding: const EdgeInsets.only(left: 24, right: 24, top: 20, bottom: 5),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Nature Memories',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Where silence heals and beauty speaks',
                          style: GoogleFonts.outfit(
                            color: Colors.grey[500],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // 1. Filtering buttons
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
                  sliver: SliverToBoxAdapter(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      child: Row(
                        children: [
                          _buildFilterButton('all', 'All Memories'),
                          const SizedBox(width: 12),
                          _buildFilterButton('greenery', 'Greenery'),
                          const SizedBox(width: 12),
                          _buildFilterButton('skies', 'Skies & Dusk'),
                          const SizedBox(width: 12),
                          _buildFilterButton('trails', 'Walks & Trails'),
                        ],
                      ),
                    ),
                  ),
                ),

                // 2. Responsive Staggered Masonry Grid Layout
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  sliver: SliverToBoxAdapter(
                    child: _buildMasonryGrid(filteredList, columnCount),
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 70)),
              ],
            ),

            // 3. Floating Glass Music Widget
            Positioned(
              bottom: 25,
              right: 25,
              child: _buildFloatingMusicWidget(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterButton(String category, String label) {
    final bool isActive = _activeFilter == category;
    return GestureDetector(
      onTap: () {
        setState(() {
          _activeFilter = category;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 22),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFFFD369) : Colors.white.withOpacity(0.03),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isActive ? const Color(0xFFFFD369) : Colors.white.withOpacity(0.08),
          ),
          boxShadow: [
            if (isActive)
              BoxShadow(
                color: const Color(0xFFFFD369).withOpacity(0.2),
                blurRadius: 15,
                offset: const Offset(0, 4),
              )
          ],
        ),
        child: Text(
          label,
          style: GoogleFonts.outfit(
            color: isActive ? Colors.black : Colors.grey[400],
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  // Staggered Masonry Layout (divides list into columns)
  Widget _buildMasonryGrid(List<Map<String, dynamic>> items, int columns) {
    // Initialize empty lists representing the columns
    List<List<Map<String, dynamic>>> columnData = List.generate(
      columns,
      (_) => <Map<String, dynamic>>[],
    );

    // Distribute data cards evenly among columns
    for (int i = 0; i < items.length; i++) {
      columnData[i % columns].add(items[i]);
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(columns, (colIndex) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Column(
              children: columnData[colIndex].map((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _buildNatureCard(item),
                );
              }).toList(),
            ),
          ),
        );
      }),
    );
  }

  // Elegant visual Card
  Widget _buildNatureCard(Map<String, dynamic> item) {
    final String imagePath = 'assets/nature${item["id"]}.jpg';

    return GestureDetector(
      onTap: () => _openLightbox(item),
      child: Container(
        height: item["height"],
        decoration: BoxDecoration(
          color: const Color(0xFF0D1B2A).withOpacity(0.35),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withOpacity(0.06)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Photo with offline gradient handler
              Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF021E14), Color(0xFF0A3019)], // Nature forest look
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        item["icon"],
                        color: const Color(0xFFFFD369).withOpacity(0.8),
                        size: 38,
                      ),
                    ),
                  );
                },
              ),

              // Bottom Vignette Gradient
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.2),
                        Colors.black.withOpacity(0.9),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ),

              // Overlay Title Texts
              Positioned(
                bottom: 16,
                left: 16,
                right: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      item["title"],
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFFFD369),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item["desc"],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        fontSize: 11,
                        color: Colors.grey[400],
                        height: 1.3,
                      ),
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

  // Floating Music bar widgets
  Widget _buildFloatingMusicWidget() {
    return GestureDetector(
      onTap: _toggleMusic,
      child: Container(
        height: 52,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: const Color(0xFF07121C).withOpacity(0.85),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: _isPlayingMusic ? const Color(0xFFFFD369) : Colors.white10,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
            if (_isPlayingMusic)
              BoxShadow(
                color: const Color(0xFFFFD369).withOpacity(0.08),
                blurRadius: 10,
              )
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedRotation(
              turns: _isPlayingMusic ? 1.0 : 0.0,
              duration: const Duration(seconds: 4),
              child: Icon(
                FontAwesomeIcons.music,
                color: _isPlayingMusic ? const Color(0xFFFFD369) : Colors.grey[400],
                size: 15,
              ),
            ),
            const SizedBox(width: 12),
            // Music wave visualizer lines
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(5, (index) {
                return AnimatedBuilder(
                  animation: _visualizerController,
                  builder: (context, child) {
                    final double animationVal = _visualizerController.value;
                    // Mathematical oscillation for visual bouncing
                    final double scaleHeight = _isPlayingMusic
                        ? (math.sin((animationVal * 2 * math.pi) + (index * 0.8)).abs() * 14.0 + 3.0)
                        : 3.0;

                    return Container(
                      width: 2,
                      height: scaleHeight,
                      margin: const EdgeInsets.symmetric(horizontal: 1.5),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFD369),
                        borderRadius: BorderRadius.circular(1),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  // Lightbox view featuring pinch-to-zoom (InteractiveViewer) in Flutter
  void _openLightbox(Map<String, dynamic> item) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            width: 500,
            decoration: BoxDecoration(
              color: const Color(0xFF040A12),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white10),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header navigation
                Padding(
                  padding: const EdgeInsets.only(left: 24, right: 24, top: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        item["title"],
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFFFFD369),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(FontAwesomeIcons.xmark, size: 18, color: Colors.grey),
                      )
                    ],
                  ),
                ),

                // Interactive Pinch-to-zoom area
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: InteractiveViewer(
                        clipBehavior: Clip.none,
                        maxScale: 4.0,
                        child: Image.asset(
                          'assets/nature${item["id"]}.jpg',
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [Color(0xFF021E14), Color(0xFF0A3019)],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                              ),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      item["icon"],
                                      color: const Color(0xFFFFD369),
                                      size: 55,
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      'PINCH TO ZOOM SIMULATION',
                                      style: GoogleFonts.outfit(
                                        fontSize: 10,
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
                  ),
                ),

                // Description
                Padding(
                  padding: const EdgeInsets.only(left: 24, right: 24, bottom: 24),
                  child: Text(
                    '${item["desc"]} Strolling during breaks between modules around Warangal campus, capturing natural sights, sunsets, and forest greenery, giving us healing frames to recover coding energies.',
                    style: GoogleFonts.outfit(
                      fontSize: 13.5,
                      color: Colors.grey[300],
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
