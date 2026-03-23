import 'package:flutter/material.dart';
import 'package:personal_portfolio/pages/home_page.dart';
import 'package:personal_portfolio/pages/project_page.dart';
import 'package:personal_portfolio/widgets/custom_bottom_nav_bar.dart';

class CustomScaffold extends StatefulWidget {
  const CustomScaffold({super.key});

  @override
  State<CustomScaffold> createState() => _CustomScaffoldState();
}

class _CustomScaffoldState extends State<CustomScaffold> {
  int currentIndex = 0;
  final List<Widget> screens = [
    Center(child: HomePage()),
    Center(child: ProjectPage()),
    Center(child: Text("saca")),
  ];

  void changeIndex(int newIndex) {
    setState(() {
      currentIndex = newIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentIndex, children: screens),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: currentIndex,
        changeIndex: changeIndex,
      ),
    );
  }
}
