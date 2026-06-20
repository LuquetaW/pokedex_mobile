import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex/ui/main_screen.dart';
import 'package:pokedex/ui/screens/home/home_screen.dart';
import 'package:pokedex/ui/screens/types/type_screen.dart';
import 'package:pokedex/ui/screens/favorites/favorite_screen.dart';
import 'package:pokedex/ui/screens/pokemon_detail/pokemon_detail_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/home',
  routes: [
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) => MainScreen(child: child),
      routes: [
        GoRoute(
          path: '/home',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: HomeScreen(),
          ),
        ),
        GoRoute(
          path: '/types',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: TypeScreen(),
          ),
        ),
        GoRoute(
          path: '/favorites',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: FavoriteScreen(),
          ),
        ),
      ],
    ),
    GoRoute(
      path: '/detail/:pokemonId',
      parentNavigatorKey: _rootNavigatorKey,
      pageBuilder: (context, state) {
        final id = int.tryParse(state.pathParameters['pokemonId'] ?? '') ?? 1;
        return CustomTransitionPage(
          child: PokemonDetailScreen(pokemonId: id),
          transitionsBuilder: (context, animation, secondary, child) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 1),
                end: Offset.zero,
              ).animate(CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
              )),
              child: child,
            );
          },
        );
      },
    ),
  ],
);
