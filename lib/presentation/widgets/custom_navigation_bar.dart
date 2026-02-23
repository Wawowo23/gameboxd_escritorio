import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomNavigationBar extends StatelessWidget {
  const CustomNavigationBar({super.key,required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
     return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: index,
      items: _iconos,
      selectedItemColor: Colors.red,
      unselectedItemColor: Colors.white,
      backgroundColor: const Color.fromARGB(255, 21, 28, 20),
      onTap: (value) {context.pushReplacement(_links[value]);
      },
    );
  }
}

final List<BottomNavigationBarItem> _iconos = [
  BottomNavigationBarItem(icon: Icon(Icons.search_outlined),label: 'Explora'),
  BottomNavigationBarItem(icon: Icon(Icons.favorite_outline),label: 'Favoritos'),
  BottomNavigationBarItem(icon: Icon(Icons.badge_outlined),label: 'Reservas'),
  BottomNavigationBarItem(icon: Icon(Icons.person),label: 'Perfil'),
];

final List<String> _links = [
  '/explora_page',
  '/favoritos',
  '/reservas',
  '/perfil'
];
