import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/bengkel/presentation/screens/bengkel_screen.dart';
import '../features/home/presentation/screens/home_screen.dart';
import '../features/home/presentation/screens/onboarding_screen.dart';
import '../features/home/presentation/screens/settings_screen.dart';
import '../features/motor/presentation/providers/motor_providers.dart';
import '../features/motor/presentation/screens/edit_motor_screen.dart';
import '../features/motor/presentation/screens/manage_motors_screen.dart';
import '../features/service_log/presentation/screens/service_log_screen.dart';
import '../features/trip/presentation/screens/active_trip_screen.dart';
import '../features/trip/presentation/screens/trip_history_screen.dart';

GoRouter buildRouter(WidgetRef ref) {
  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      // Send the user to onboarding when they have no motors yet, except on
      // the routes related to adding a motor (or onboarding itself).
      final motorsAsync = ref.read(motorsStreamProvider);
      final hasData = motorsAsync.hasValue;
      if (!hasData) return null;

      final motors = motorsAsync.value!;
      final loc = state.matchedLocation;
      final isOnboardingRoute =
          loc == '/onboarding' || loc == '/motors/add';
      if (motors.isEmpty && !isOnboardingRoute) {
        return '/onboarding';
      }
      if (motors.isNotEmpty && loc == '/onboarding') {
        return '/';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (_, __) => const HomeScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/motors',
        builder: (_, __) => const ManageMotorsScreen(),
      ),
      GoRoute(
        path: '/motors/add',
        builder: (_, __) => const EditMotorScreen(),
      ),
      GoRoute(
        path: '/motors/:id/edit',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          final motor = ref.read(motorsStreamProvider).maybeWhen(
                data: (list) => list.firstWhere(
                  (m) => m.id == id,
                  orElse: () => throw StateError('Motor not found'),
                ),
                orElse: () =>
                    throw StateError('Motors not loaded yet'),
              );
          return EditMotorScreen(motor: motor);
        },
      ),
      GoRoute(
        path: '/trip/active',
        builder: (_, __) => const ActiveTripScreen(),
      ),
      GoRoute(
        path: '/trip/history',
        builder: (_, state) {
          final motorId =
              int.parse(state.uri.queryParameters['motorId']!);
          return TripHistoryScreen(motorId: motorId);
        },
      ),
      GoRoute(
        path: '/service',
        builder: (_, state) {
          final motorId =
              int.parse(state.uri.queryParameters['motorId']!);
          return ServiceLogScreen(motorId: motorId);
        },
      ),
      GoRoute(
        path: '/bengkel',
        builder: (_, __) => const BengkelScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (_, __) => const SettingsScreen(),
      ),
    ],
    errorBuilder: (_, state) => Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: Center(child: Text('Halaman tidak ditemukan: ${state.error}')),
    ),
  );
}
