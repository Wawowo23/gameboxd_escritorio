import 'package:examen_t3_programacion/providers/usuario_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
        final userProvider = Provider.of<UsuarioProvider>(context,listen: false);

    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: () {
        userProvider.logOut();
        context.pushReplacement('/home');
      }),
    );
  }
}