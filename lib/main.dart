// JalanDulu - Aplikasi Perencanaan Perjalanan Wisata
// Main entry point dengan navigasi utama (BottomNavigationBar / NavigationRail responsive)

import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/my_trip_page.dart';
import 'pages/packing_list_page.dart';
import 'utils/app_theme.dart';
import 'utils/responsive.dart';

void main() {
  runApp(const JalanDuluApp());
}

class JalanDuluApp extends StatelessWidget {
  const JalanDuluApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JalanDulu',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const MainNavigation(),
    );
  }
}

// Main Navigation dengan BottomNavigationBar (mobile/tablet) atau NavigationRail (desktop)
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  // Daftar halaman utama (Home, My Trip, Packing List)
  final List<Widget> _pages = [
    const HomePage(),
    const MyTripPage(),
    const PackingListPage(),
  ];

  // Label untuk navigasi
  final List<String> _labels = ['Beranda', 'Perjalanan', 'Packing'];
  final List<IconData> _icons = [
    Icons.home_outlined,
    Icons.luggage_outlined,
    Icons.backpack_outlined,
  ];
  final List<IconData> _activeIcons = [
    Icons.home_rounded,
    Icons.luggage_rounded,
    Icons.backpack_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;

    return Scaffold(
      body: Row(
        children: [
          // Desktop: NavigationRail di sebelah kiri
          if (responsive.isDesktop)
            NavigationRail(
              selectedIndex: _currentIndex,
              onDestinationSelected: (index) => setState(() => _currentIndex = index),
              labelType: NavigationRailLabelType.all,
              backgroundColor: Colors.white,
              selectedIconTheme: const IconThemeData(color: AppColors.primary),
              unselectedIconTheme: const IconThemeData(color: AppColors.grey500),
              selectedLabelTextStyle: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelTextStyle: const TextStyle(
                color: AppColors.grey500,
                fontWeight: FontWeight.w400,
              ),
              destinations: List.generate(_pages.length, (index) {
                return NavigationRailDestination(
                  icon: Icon(_icons[index]),
                  selectedIcon: Icon(_activeIcons[index]),
                  label: Text(_labels[index]),
                );
              }),
            ),
          // Konten halaman (mengisi sisa layar)
          Expanded(
            child: IndexedStack(
              index: _currentIndex,
              children: _pages,
            ),
          ),
        ],
      ),
      // Mobile/Tablet: BottomNavigationBar di bawah; Desktop: null (NavigationRail di body)
      bottomNavigationBar: responsive.isDesktop
          ? null
          : Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: BottomNavigationBar(
                currentIndex: _currentIndex,
                onTap: (index) => setState(() => _currentIndex = index),
                items: List.generate(_pages.length, (index) {
                  return BottomNavigationBarItem(
                    icon: Icon(_icons[index]),
                    activeIcon: Icon(_activeIcons[index]),
                    label: _labels[index],
                  );
                }),
              ),
            ),
    );
  }
}