import 'package:flutter/material.dart';

class ScreenSkeleton extends StatefulWidget {
  const ScreenSkeleton({super.key});

  @override
  State<ScreenSkeleton> createState() => ScreenSkeletonState();
}
//Skeleton для всплывающих и модальных окон
class ScreenSkeletonState extends State<ScreenSkeleton> {
  int _currentIndex = 0;
  final List<Widget> _screens = [
    Center(child: Text('Главная', style: TextStyle(fontSize: 24))),
    Center(child: Text('Задачи', style: TextStyle(fontSize: 24))),
    Center(child: Text('Уведомления', style: TextStyle(fontSize: 24))),
    Center(child: Text('Профиль', style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed, // чтобы все иконки показывались
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Главная',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.task),
            label: 'Задачи',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Уведомления',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Профиль',
          ),
        ],
      ),
    );
  }
}