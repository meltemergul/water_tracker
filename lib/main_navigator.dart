// lib/main_navigator.dart

import 'package:flutter/material.dart';
import 'package:water_tracker/screens/profile_screen.dart';
import 'package:water_tracker/screens/water_screen.dart';
import 'package:water_tracker/screens/home_screen.dart';
import 'package:water_tracker/screens/articles_screen.dart';
import 'package:water_tracker/screens/chatbot_screen.dart';
import 'data/water_data_model.dart';

class MainNavigator extends StatefulWidget {
  const MainNavigator({Key? key}) : super(key: key);

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  int _selectedIndex = 4; // Uygulama direkt Water ekranında açılsın

  // GİRİŞ YAPAN KULLANICININ VERİSİNİ TEMSİL EDEN MOCK DATA
  // CSV dosyasındaki User3'ün verilerini baz alıyoruz.
  // Şehir ortalamasını da 155L olarak varsayalım.
  final WaterConsumptionData loggedInUserData = WaterConsumptionData(
    userName: 'User3',
    city: 'Istanbul',
    consumption: 142,
    cityAverage: 155,
  );

  late final List<Widget> _widgetOptions;

  @override
  void initState() {
    super.initState();
    // Veriyi kullanarak widget listesini oluştur
    _widgetOptions = <Widget>[
         const HomeScreen(),
      const ProfileScreen(),
      const ArticlesPage(),
      const ChatbotScreen(),
      WaterScreen(userData: loggedInUserData), // WaterScreen'e veriyi burada yolluyoruz!
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Ana Sayfa'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profil'),
          BottomNavigationBarItem(icon: Icon(Icons.article_outlined), activeIcon: Icon(Icons.article), label: 'Makaleler'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), activeIcon: Icon(Icons.chat_bubble), label: 'Chatbot'),
          BottomNavigationBarItem(icon: Icon(Icons.water_drop_outlined), activeIcon: Icon(Icons.water_drop), label: 'Su Tüketimi'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
      ),
    );
  }
}