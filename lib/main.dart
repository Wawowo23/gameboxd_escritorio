import 'package:examen_t3_programacion/providers/bnb_provider.dart';
import 'package:examen_t3_programacion/providers/usuario_provider.dart';
import 'package:examen_t3_programacion/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(AppState());
}

class AppState extends StatelessWidget {
  const AppState({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
    providers: [
      ChangeNotifierProvider(
        create: (_) => UsuarioProvider(),
        ),
        ChangeNotifierProvider(
        create: (_) => BnbProvider(),
        ),
        
    ],
    child: MainApp());
  }
}


class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Color.fromRGBO(255, 72, 87, 1)),
      
    );
  }
}
