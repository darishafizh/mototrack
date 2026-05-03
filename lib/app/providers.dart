import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/database/app_database.dart';
import '../core/location/location_service.dart';
import '../core/notifications/notification_service.dart';
import '../features/bengkel/data/places_api.dart';
import '../features/motor/data/motor_repository.dart';
import '../features/service_log/data/service_log_repository.dart';
import '../features/trip/data/trip_repository.dart';

/// Shared application-level providers.
///
/// All repositories are wired up here so individual feature providers can
/// stay small and focused.
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final motorRepositoryProvider = Provider<MotorRepository>((ref) {
  return MotorRepository(ref.watch(databaseProvider));
});

final tripRepositoryProvider = Provider<TripRepository>((ref) {
  return TripRepository(ref.watch(databaseProvider));
});

final serviceLogRepositoryProvider = Provider<ServiceLogRepository>((ref) {
  return ServiceLogRepository(ref.watch(databaseProvider));
});

final locationServiceProvider = Provider<LocationService>((ref) {
  return LocationService();
});

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService(FlutterLocalNotificationsPlugin());
});

final placesApiProvider = Provider<PlacesApi>((ref) {
  final api = PlacesApi();
  ref.onDispose(api.dispose);
  return api;
});
