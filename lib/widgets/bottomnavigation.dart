import 'package:flutter/material.dart';
import 'package:primeclone/screens/home.dart';
import 'package:primeclone/screens/primeScreen.dart';
import 'package:primeclone/screens/searchScreen.dart';


class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
 

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,

  });

  void _onItemTapped(BuildContext context, int index) {
    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const PrimeScreen()),
      );
    } else if (index == 4) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => Searchscreen()),
      );
    }
    
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: Colors.black,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      currentIndex: currentIndex,
      onTap: (index) => _onItemTapped(context, index),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.verified_user_outlined), label: "Prime"),
        BottomNavigationBarItem(icon: Icon(Icons.category_outlined), label: "Subscriptions"),
        BottomNavigationBarItem(icon: Icon(Icons.file_download_outlined), label: "Downloads"),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
      ],
    );
  }
}
