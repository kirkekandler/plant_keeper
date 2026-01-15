import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:plant_keeper/views/add_plant/add_plant_view.dart';
import 'package:plant_keeper/views/edit_plant/edit_plant_view.dart';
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
        path: '/add-plant',
        builder: (BuildContext context, GoRouterState state) {
          final plant = state.extra as Plant?;
          return AddPlantView(initialPlant: plant);
        }
    ),
    GoRoute(
        path: '/plant-details',
        builder: (BuildContext context, GoRouterState state) {
          final plant = state.extra as Plant;
          return PlantDetailView(plant: plant);
        }
    ),
    GoRoute(
        path: '/edit-plant',
        builder: (BuildContext context, GoRouterState state) {
          final plant = state.extra as Plant;
          return EditPlantView(plant: plant);
        }
    ),
  ],
);