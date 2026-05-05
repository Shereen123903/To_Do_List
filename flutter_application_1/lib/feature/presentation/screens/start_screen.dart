import 'package:flutter/material.dart';
import 'package:flutter_application_1/feature/presentation/screens/home_screen.dart';
import 'package:flutter_application_1/feature/presentation/screens/profile_screen.dart';

class StartScreen extends StatefulWidget {
  StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  int index = 0;
  final List<Widget> bodyScreens = [
    HomeScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final colorAccess=Theme.of(context).colorScheme ;
    return Scaffold(
      backgroundColor: colorAccess.background,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        leading: Icon(Icons.dashboard_outlined,color: colorAccess.primary,),
        title: Text(
          'Task Architect',
          style: TextStyle(fontWeight: FontWeight.bold,color: colorAccess.primary),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: CircleAvatar(
              radius: 20,
              child: Image.asset(''),
            ),
          ),
        ],
      ),
      body:bodyScreens[index],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20))
        ),
        child: BottomNavigationBar(
          selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
          currentIndex: index,
          backgroundColor: colorAccess.background,
          selectedItemColor: colorAccess.primary,
          unselectedItemColor: colorAccess.surfaceContainerLow,
          
          onTap: (value) {
            setState(() {
              index = value;
            });
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: 'HOME',
            ),
           
            
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: 'PROFILE',
            ),
          ],
        ),
      ),
    );
  }
}
