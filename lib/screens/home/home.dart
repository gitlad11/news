import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/screens/home/components/main_page.dart';
import 'package:untitled/screens/home/components/tasks_page.dart';
import 'package:untitled/store/nagivation/navigation_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();
  final email= '';

  @override
  void initState() {
    getUser();
  }

  void getUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? email = prefs.getString('email');
    setState(() {
      email = email ?? '';
    });
}
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final List<Widget> screens = [
      Center(child: MainPage(url: 'https://onaidocs.kz/')),
      Center(child: TasksPage()),
      Center(child: Text('Уведомления', style: TextStyle(fontSize: 24))),
      Center(child: Text('Профиль: $email', style: TextStyle(fontSize: 24))),
    ];

    return BlocProvider(
      create: (_) => NavigationBloc(),
      child: BlocBuilder<NavigationBloc, NavigationState>(
        builder: (context, state) {
          return Scaffold(
            body: PageView(
              controller: _pageController,
              children: screens,
              onPageChanged: (index) {
                context.read<NavigationBloc>().add(TabChanged(index));
                setState(() {
                  _currentIndex = index;
                });
              },
              physics: const BouncingScrollPhysics(),
            ),
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: state.currentIndex,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: Colors.blue,
              unselectedItemColor: Colors.grey,
              onTap: (index) {
                context.read<NavigationBloc>().add(TabChanged(index));
                _pageController.animateToPage(
                  index,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              },
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined),
                  label: 'Главная',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.add_task_outlined),
                  label: 'Задачи',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.notifications_outlined),
                  label: 'Уведомления',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_outline),
                  label: 'Профиль',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
