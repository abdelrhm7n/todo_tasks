import 'package:first_project_usama/features/tasks/completed_screen.dart';
import 'package:first_project_usama/features/profile/profile_screen.dart';
import 'package:first_project_usama/features/tasks/tasks_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../home/home_screen.dart';

class MainScreens extends StatefulWidget {
  const MainScreens({super.key});

  @override
  State<MainScreens> createState() => _MainScreensState();
}

class _MainScreensState extends State<MainScreens> {
  List<Widget> screens = [
    HomeScreen(),
    TasksScreen(),
    CompletedScreen(),
    ProfileScreen(),
  ];
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        currentIndex: currentIndex,

        items: [
          BottomNavigationBarItem(
            icon: _buildSvgPicture('assets/home.svg', 0),
            label: 'Home',
            backgroundColor: Color(0xff15B86C),
          ),
          BottomNavigationBarItem(
            icon: _buildSvgPicture('assets/tasks.svg', 1),
            label: 'To Do',
          ),
          BottomNavigationBarItem(
            icon: _buildSvgPicture('assets/completed.svg', 2),
            label: 'Completed',
          ),
          BottomNavigationBarItem(
            icon: _buildSvgPicture('assets/profile.svg', 3),
            label: 'Profile',
          ),
        ],
      ),
      body: SafeArea(child: screens[currentIndex]),
    );
  }

  SvgPicture _buildSvgPicture(String path, int index) {
    return SvgPicture.asset(
      path,
      colorFilter: ColorFilter.mode(
        currentIndex == index ? Color(0xff15B86C) : Color(0xffC6C6C6),
        BlendMode.srcIn,
      ),
    );
  }
}
