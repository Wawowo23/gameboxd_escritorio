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
  BottomNavigationBarItem(icon: Icon(Icons.home),label: 'Inicio'),
  BottomNavigationBarItem(icon: Icon(Icons.list),label: 'Listas'),
  BottomNavigationBarItem(icon: Icon(Icons.text_snippet_outlined),label: 'Reviews'),
  BottomNavigationBarItem(icon: Icon(Icons.person),label: 'Perfil'),
];

final List<String> _links = [
  '/home',
  '/lists',
  '/reviews',
  '/profile'
];
