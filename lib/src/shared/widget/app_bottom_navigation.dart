import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:go_router/go_router.dart';
import 'package:bakery_app/src/shared/constant/color.dart';

class AppBottomNavigation extends StatelessWidget {
  final String location;
  const AppBottomNavigation({super.key, required this.location});

  @override
  Widget build(BuildContext context) {
    int selectedIndex = 0;

    if (location.startsWith('/order')) {
      selectedIndex = 1;
    } else if (location.startsWith('/profile')) {
      selectedIndex = 2;
    }

    return NavigationBar(
      selectedIndex: selectedIndex,
      indicatorColor: kColorPrimary.withOpacity(0.1),
      onDestinationSelected: (int index) {
        // 🔹 Hindari navigasi ulang ke halaman yang sama
        if (index == selectedIndex) return;

        switch (index) {
          case 0:
            context.goNamed('home');
            break;
          case 1:
            context.goNamed('order');
            break;
          case 2:
            context.goNamed('profile'); 
            break;
        }
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(TablerIcons.smart_home),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(TablerIcons.basket),
          label: 'Order',
        ),
        NavigationDestination(
          icon: Icon(TablerIcons.user),
          label: 'Profile',
        ),
      ],
    );
  }
}
