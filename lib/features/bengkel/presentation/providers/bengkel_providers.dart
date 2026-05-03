import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../app/providers.dart';
import '../../domain/bengkel.dart';

final nearbyBengkelProvider = FutureProvider<List<Bengkel>>((ref) async {
  final location = ref.watch(locationServiceProvider);
  final places = ref.watch(placesApiProvider);

  final hasPermission = await location.ensurePermission();
  if (!hasPermission) {
    throw StateError(
      'Izin lokasi diperlukan untuk mencari bengkel terdekat.',
    );
  }

  final Position position = await location.getCurrentPosition();
  return places.searchBengkel(
    lat: position.latitude,
    lng: position.longitude,
  );
});

final currentPositionProvider = FutureProvider<Position>((ref) async {
  final location = ref.watch(locationServiceProvider);
  final hasPermission = await location.ensurePermission();
  if (!hasPermission) {
    throw StateError('Izin lokasi tidak diberikan.');
  }
  return location.getCurrentPosition();
});
