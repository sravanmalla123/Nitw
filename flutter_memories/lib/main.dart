import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'pages/home_page.dart';
import 'pages/ceremony_page.dart';
import 'pages/friends_page.dart';
import 'pages/nature_page.dart';

void main() {
  runApp(const NitwMemoriesApp());
}

class NitwMemoriesApp extends StatelessWidget {
  const NitwMemoriesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NITW Internship Memories',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF040A12),
        primaryColor: const Color(0xFFFFD369),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFFD369),
          secondary: Color(0xFF2ECC71),
          surface: Color(0xFF0D1B2A),
          background: Color(0xFF040A12),
        ),
        textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme).copyWith(
          titleLarge: GoogleFonts.spaceGrotesk(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          headlineMedium: GoogleFonts.spaceGrotesk(
            fontWeight: FontWeight.w800,
            color: const Color(0xFFFFD369),
          ),
        ),
        useMaterial3: true,
      ),
      home: const MainNavigationShell(),
    );
  }
}

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const CeremonyPage(),
    const FriendsPage(),
    const NaturePage(),
  ];

  @override
  Widget build(BuildContext context) {
    // Check width for responsive layout
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isWide = screenWidth > 800;

    return Scaffold(
      body: isWide
          ? Row(
              children: [
                // Navigation Rail for Web/Tablet
                NavigationRail(
                  selectedIndex: _currentIndex,
                  onDestinationSelected: (int index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  backgroundColor: const Color(0xFF08121E),
                  indicatorColor: const Color(0xFFFFD369).withOpacity(0.2),
                  extended: screenWidth > 1100,
                  labelType: screenWidth > 1100
                      ? NavigationRailLabelType.none
                      : NavigationRailLabelType.all,
                  leading: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Text(
                      'NITW',
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFFFFD369),
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(FontAwesomeIcons.house),
                      selectedIcon: Icon(FontAwesomeIcons.house, color: Color(0xFFFFD369)),
                      label: Text('Home'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(FontAwesomeIcons.graduationCap),
                      selectedIcon: Icon(FontAwesomeIcons.graduationCap, color: Color(0xFFFFD369)),
                      label: Text('Ceremony'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(FontAwesomeIcons.userGroup),
                      selectedIcon: Icon(FontAwesomeIcons.userGroup, color: Color(0xFFFFD369)),
                      label: Text('Friends'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(FontAwesomeIcons.leaf),
                      selectedIcon: Icon(FontAwesomeIcons.leaf, color: Color(0xFFFFD369)),
                      label: Text('Nature'),
                    ),
                  ],
                ),
                const VerticalDivider(thickness: 1, width: 1, color: Colors.white10),
                Expanded(
                  child: _pages[_currentIndex],
                ),
              ],
            )
          : _pages[_currentIndex], // Content for mobile
      bottomNavigationBar: isWide
          ? null
          : Container(
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: Colors.white10, width: 0.5),
                ),
              ),
              child: BottomNavigationBar(
                currentIndex: _currentIndex,
                onTap: (int index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                backgroundColor: const Color(0xFF060E18),
                selectedItemColor: const Color(0xFFFFD369),
                unselectedItemColor: Colors.grey[500],
                type: BottomNavigationBarType.fixed,
                showUnselectedLabels: true,
                selectedLabelStyle: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 11),
                unselectedLabelStyle: GoogleFonts.outfit(fontSize: 11),
                elevation: 10,
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(FontAwesomeIcons.house, size: 18),
                    label: 'Home',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(FontAwesomeIcons.graduationCap, size: 18),
                    label: 'Ceremony',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(FontAwesomeIcons.userGroup, size: 18),
                    label: 'Friends',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(FontAwesomeIcons.leaf, size: 18),
                    label: 'Nature',
                  ),
                ],
              ),
            ),
    );
  }
}
