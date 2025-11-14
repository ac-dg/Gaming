import 'package:flutter/material.dart';

class EditProfilePage extends StatefulWidget {
  final String currentName;
  final String currentBio;
  final List<String> currentGames;

  const EditProfilePage({
    super.key,
    required this.currentName,
    required this.currentBio,
    required this.currentGames,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController nameController;
  late TextEditingController bioController;
  late TextEditingController game1Controller;
  late TextEditingController game2Controller;
  late TextEditingController game3Controller;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.currentName);
    bioController = TextEditingController(text: widget.currentBio);
    game1Controller = TextEditingController(
      text: widget.currentGames.isNotEmpty ? widget.currentGames[0] : '',
    );
    game2Controller = TextEditingController(
      text: widget.currentGames.length > 1 ? widget.currentGames[1] : '',
    );
    game3Controller = TextEditingController(
      text: widget.currentGames.length > 2 ? widget.currentGames[2] : '',
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    bioController.dispose();
    game1Controller.dispose();
    game2Controller.dispose();
    game3Controller.dispose();
    super.dispose();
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
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  offset: Offset(0, 4),
                  blurRadius: 6,
                ),
              ],
            ),
            child: const Center(
              child: Padding(
                padding: EdgeInsets.only(top: 30),
                child: Text(
                  "Edit Profile",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),

          // Body content
          Expanded(
            child: SingleChildScrollView(
              child: Center(
                child: Column(
                  children: [
                    const SizedBox(height: 30),
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: 60,
                          backgroundColor: const Color.fromRGBO(
                            91,
                            184,
                            139,
                            1,
                          ),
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
                            onTap: () {
                              print("Change profile picture tapped");
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.black,
                                  width: 2,
                                ),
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
                    SizedBox(
                      width: 250,
                      height: 35,
                      child: TextField(
                        controller: nameController,
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          label: Align(
                            alignment: Alignment.center,
                            child: Text(
                              "Name",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 25,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),
                    SizedBox(
                      width: 210,
                      height: 35,
                      child: TextField(
                        controller: bioController,
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          label: Align(
                            alignment: Alignment.center,
                            child: Text(
                              "Bio",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 25,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Add your Favorite Games",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 3),
                    SizedBox(
                      width: 350,
                      height: 60,
                      child: TextField(
                        controller: game1Controller,
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Color.fromRGBO(78, 152, 119, 1),
                          label: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Empty",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: Colors.grey[400],
                              ),
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 1),
                    SizedBox(
                      width: 350,
                      height: 50,
                      child: TextField(
                        controller: game2Controller,
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Color.fromRGBO(78, 152, 119, 1),
                          label: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Empty",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: Colors.grey[400],
                              ),
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 3),
                    SizedBox(
                      width: 350,
                      height: 60,
                      child: TextField(
                        controller: game3Controller,
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Color.fromRGBO(78, 152, 119, 1),
                          label: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Empty",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: Colors.grey[400],
                              ),
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.fromLTRB(60, 20, 0, 0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              print("cancel changes");
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 32,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              "Cancel",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.red,
                              ),
                            ),
                          ),
                          SizedBox(width: 20),
                          ElevatedButton(
                            onPressed: () {
                              // Collect all games, filtering out empty ones
                              List<String> games =
                                  [
                                        game1Controller.text,
                                        game2Controller.text,
                                        game3Controller.text,
                                      ]
                                      .where((game) => game.trim().isNotEmpty)
                                      .toList();

                              // Return the updated profile data
                              Navigator.pop(context, {
                                'name': nameController.text,
                                'bio': bioController.text,
                                'games': games,
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color.fromRGBO(76, 175, 130, 1),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 32,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              "Save Changes",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 50),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      // Bottom navigation bar (similar to HomePage)
      bottomNavigationBar: Container(
        height: 130,
        decoration: BoxDecoration(
          color: const Color(0xFF4CAF82),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(40)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _NavItem(
              imagePath: 'assets/weather.png',
              label: 'Weather',
              isSelected: false,
              onTap: () => _handleNavTap(context),
            ),
            _NavItem(
              imagePath: 'assets/diary.png',
              label: 'Diary',
              isSelected: false,
              onTap: () => _handleNavTap(context),
            ),
            _NavItem(
              imagePath: 'assets/imagesgamerprofile.png',
              label:
                  ''
                  '',
              isSelected: true,
              onTap: () => _handleNavTap(context),
            ),
          ],
        ),
      ),
    );
  }

  void _handleNavTap(BuildContext context) async {
    bool? discard = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Discard changes?"),
        content: const Text(
          "You have unsaved changes. Do you want to leave this page?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("No"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Yes"),
          ),
        ],
      ),
    );

    if (discard == true) {
      Navigator.pop(context);
    }
  }
}

// Reusable bottom nav item widget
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
                color: isSelected ? Colors.white : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
