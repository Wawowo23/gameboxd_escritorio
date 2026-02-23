
import 'package:escritorio_gameboxd/models/collection_model.dart';
import 'package:escritorio_gameboxd/models/juego_model.dart';
import 'package:escritorio_gameboxd/models/review_model.dart';
import 'package:escritorio_gameboxd/presentation/screens/collection_detail_screen.dart';
import 'package:escritorio_gameboxd/presentation/screens/collection_list_screen.dart';
import 'package:escritorio_gameboxd/presentation/screens/game_detail_screen.dart';
import 'package:escritorio_gameboxd/presentation/screens/home_screen.dart';
import 'package:escritorio_gameboxd/presentation/screens/login_screen.dart';
import 'package:escritorio_gameboxd/presentation/screens/profile_screen.dart';
import 'package:escritorio_gameboxd/presentation/screens/registro_screen.dart';
import 'package:escritorio_gameboxd/presentation/screens/review_detail_screen.dart';
import 'package:escritorio_gameboxd/presentation/screens/review_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';


CustomTransitionPage buildPageWithTransition<T>({
  required BuildContext context, 
  required GoRouterState state, 
  required Widget child,
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      
      return FadeTransition(opacity: animation, child: child);
      
      
    },
  );
}

GoRouter createRouter(String initialLocation) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: '/',
        pageBuilder: (context, state) => buildPageWithTransition(
          context: context,
          state: state,
          child: const LoginScreen(),
        ),
      ),
      GoRoute(
        path: '/registro',
        pageBuilder: (context, state) => buildPageWithTransition(
          context: context,
          state: state,
          child: const RegistroScreen(),
        ),
      ),
      GoRoute(
        path: '/home',
        pageBuilder: (context, state) => buildPageWithTransition(
          context: context,
          state: state,
          child: const HomeScreen(),
        ),
      ),
      GoRoute(
        path: '/reviews',
        pageBuilder: (context, state) => buildPageWithTransition(
          context: context,
          state: state,
          child: const ReviewListScreen(),
        ),
      ),
      GoRoute(
        path: '/lists',
        pageBuilder: (context, state) => buildPageWithTransition(
          context: context,
          state: state,
          child: const CollectionListScreen(),
        ),
      ),
      GoRoute(
        path: '/profile',
        pageBuilder: (context, state) => buildPageWithTransition(
          context: context,
          state: state,
          child: const ProfileScreen(),
        ),
      ),
      GoRoute(
        path: '/detalle_juego',
        pageBuilder: (context, state) {
          final Juego juego = state.extra! as Juego;
          return buildPageWithTransition(
            context: context,
            state: state,
            child: GameDetailScreen(juego: juego),
          );
        },
      ),
      GoRoute(
        path: '/detalle_review',
        pageBuilder: (context, state) {
          final Review review = state.extra! as Review;
          return buildPageWithTransition(
            context: context,
            state: state,
            child: ReviewDetailScreen(review: review),
          );
        },
      ),
      GoRoute(
        path: '/detalle_coleccion',
        pageBuilder: (context, state) {
          final Collection collection = state.extra! as Collection;
          return buildPageWithTransition(
            context: context,
            state: state,
            child: CollectionDetailScreen(collection: collection),
          );
        },
      ),
    ],
  );
}