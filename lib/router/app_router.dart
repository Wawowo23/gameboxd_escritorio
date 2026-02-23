import 'package:examen_t3_programacion/main.dart';
import 'package:examen_t3_programacion/models/usuario_model.dart';
import 'package:examen_t3_programacion/presentation/screen/explore_screen.dart';
import 'package:examen_t3_programacion/presentation/screen/home_screen.dart';
import 'package:examen_t3_programacion/presentation/screen/main_screen.dart';
import 'package:examen_t3_programacion/presentation/screen/perfil_screen.dart';
import 'package:examen_t3_programacion/presentation/screen/registro_screen.dart';
import 'package:examen_t3_programacion/presentation/screen/splash_screen.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
    initialLocation: '/',
    routes: [
        GoRoute(
            path: '/home',
            builder: (context, state) {
              
              return HomeScreen();
            },
            ),
            GoRoute(
            path: '/perfil',
            builder: (context, state) {
              
              return PerfilScreen();
            },
            ),
        GoRoute(
            path: '/',
            builder: (context, state) => SplashScreen(),
            ),
            // GoRoute(
            // path: '/main',
            // builder: (context, state) => MainScreen(),
            // ),
        GoRoute(
            path: '/explora_page',
            builder: (context, state) => ExploreScreen(),
          ),
          GoRoute(
            path: '/registro',
            builder: (context, state) => RegistroScreen(),
          ),
    ]);