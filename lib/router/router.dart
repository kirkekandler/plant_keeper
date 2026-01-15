import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import '../state/plants/models/plant.dart';
import '../views/auth_view.dart';
import '../views/authentication/register/register_view.dart';
import '../views/plant_details/plant_details_view.dart';

final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return const AuthView();
        }
    ),
    GoRoute(
        path: '/register',
        builder: (BuildContext context, GoRouterState state) {
          return const RegisterView();
        }
    ),
    GoRoute(
        path: '/plant-details',
        builder: (BuildContext context, GoRouterState state) {
          final plant = state.extra as Plant;
          return PlantDetailView(plant: plant);
        }
    ),
  ],
);