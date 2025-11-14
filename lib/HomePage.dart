import 'package:flutter/material.dart';

import 'DiaryPage.dart';
import 'Weather.dart';
import 'editProfile.dart';

class HomePage extends StatefulWidget {
  final String? initialNickname;

  const HomePage({super.key, this.initialNickname});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 2;

  // Profile data state
  late String profileName;
  String profileBio = "Gamer";
  List<String> favoriteGames = [
    "Grand Theft Auto 5",
    "Grow a Garden",
    "Mobile Legends",
  ];

  // Pages
  late List<Widget> _pages;

  // Titles for top container
  final List<String> _titles = ["Weather", "Diary", "Gamer Profile"];

  @override
  void initState() {
    super.initState();
    // Use the nickname from CreateProfilePage or default to "AcFromYT"
    profileName = widget.initialNickname ?? "AcFromYT";
    _updatePages();
  }

  void _updatePages() {
    _pages = [
      WeatherPage(),
      DiaryPage(),
      ProfilePage(
        name: profileName,
        bio: profileBio,
        games: favoriteGames,
        onEditProfile: _navigateToEditProfile,
      ),
    ];
  }

  void _navigateToEditProfile() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfilePage(
          currentName: profileName,
          currentBio: profileBio,
          currentGames: favoriteGames,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        profileName = result['name'];
        profileBio = result['bio'];
        favoriteGames = result['games'];
        _updatePages();
      });
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(227, 227, 227, 1),
      body: Column(
        children: [
          // Top green bar with bottom radius
          Container(
            height: 120,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFF4CAF82),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(80)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  offset: Offset(0, 4),
                  blurRadius: 6,
                ),
              ],
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 30),
                child: Text(
                  _titles[_selectedIndex],
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),

          // Page content
          Expanded(child: _pages[_selectedIndex]),
        ],
      ),

      // Bottom navigation bar
      bottomNavigationBar: Container(
        height: 130,
        decoration: const BoxDecoration(
          color: Color(0xFF4CAF82),
          borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _NavItem(
              imagePath: 'assets/weather.png',
              label: 'Weather',
              isSelected: _selectedIndex == 0,
              onTap: () => _onItemTapped(0),
            ),
            _NavItem(
              imagePath: 'assets/diary.png',
              label: 'Diary',
              isSelected: _selectedIndex == 1,
              onTap: () => _onItemTapped(1),
            ),
            _NavItem(
              imagePath: 'assets/imagesgamerprofile.png',
              label: 'Gamer Profile',
              isSelected: _selectedIndex == 2,
              onTap: () => _onItemTapped(2),
            ),
          ],
        ),
      ),
    );
  }
}

// Profile Page
class ProfilePage extends StatelessWidget {
  final String name;
  final String bio;
  final List<String> games;
  final VoidCallback onEditProfile;

  const ProfilePage({
    super.key,
    required this.name,
    required this.bio,
    required this.games,
    required this.onEditProfile,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(0, 10, 0, 0),
          child: Container(
            color: Color.fromRGBO(227, 227, 227, 1),
            child: Column(
              children: [
                const SizedBox(height: 50),
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundColor: const Color.fromRGBO(91, 184, 139, 1),
                      child: ClipOval(
                        child: Image.asset(
                          "assets/profile.png",
                          fit: BoxFit.cover,
                          width: 100,
                          height: 100,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: onEditProfile,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.black, width: 2),
                          ),
                          padding: const EdgeInsets.all(3),
                          child: const Icon(
                            Icons.add,
                            size: 20,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  bio,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color.fromRGBO(149, 40, 42, 1),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  "Favorite Games",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 5),
                ...games.map(
                  (game) => Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: _GameContainer(
                      image: _getGameImage(game),
                      name: game,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getGameImage(String gameName) {
    // Map game names to images (you can customize this)
    if (gameName.contains("Grand Theft Auto") || gameName.contains("GTA")) {
      return "assets/gta5.png";
    } else if (gameName.contains("Roblox") || gameName.contains("Garden")) {
      return "assets/roblox.png";
    } else if (gameName.contains("Mobile Legends") || gameName.contains("ML")) {
      return "assets/ml.png";
    }
    // Default image for new games
    return "assets/roblox.png";
  }
}

// Reusable game container widget
class _GameContainer extends StatelessWidget {
  final String image;
  final String name;

  const _GameContainer({required this.image, required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 65,
      width: 330,
      decoration: BoxDecoration(
        color: const Color.fromRGBO(78, 152, 119, 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(image, height: 80, width: 70),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Bottom Nav Item
class _NavItem extends StatelessWidget {
  final String imagePath;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.imagePath,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 120,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color.fromRGBO(78, 152, 119, 1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(width: 80, height: 80, child: Image.asset(imagePath)),
            const SizedBox(height: 5),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.black : Colors.black87,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
