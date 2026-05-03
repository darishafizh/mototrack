import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/env.dart';
import '../../domain/bengkel.dart';
import '../providers/bengkel_providers.dart';

class BengkelScreen extends ConsumerStatefulWidget {
  const BengkelScreen({super.key});

  @override
  ConsumerState<BengkelScreen> createState() => _BengkelScreenState();
}

class _BengkelScreenState extends ConsumerState<BengkelScreen> {
  bool _showMap = true;

  @override
  Widget build(BuildContext context) {
    final bengkelAsync = ref.watch(nearbyBengkelProvider);
    final positionAsync = ref.watch(currentPositionProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bengkel Terdekat'),
        actions: [
          IconButton(
            icon: Icon(_showMap ? Icons.list : Icons.map),
            tooltip: _showMap ? 'List view' : 'Map view',
            onPressed: () => setState(() => _showMap = !_showMap),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.invalidate(nearbyBengkelProvider);
              ref.invalidate(currentPositionProvider);
            },
          ),
        ],
      ),
      body: !Env.hasPlacesKey
          ? const _MissingKeyState()
          : bengkelAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => _ErrorState(message: e.toString()),
              data: (bengkels) {
                if (bengkels.isEmpty) {
                  return const Center(
                    child: Text('Tidak ada bengkel ditemukan dalam 5 KM.'),
                  );
                }
                return _showMap
                    ? positionAsync.when(
                        loading: () =>
                            const Center(child: CircularProgressIndicator()),
                        error: (e, _) => _ErrorState(message: e.toString()),
                        data: (position) => _BengkelMap(
                          bengkels: bengkels,
                          centerLat: position.latitude,
                          centerLng: position.longitude,
                        ),
                      )
                    : _BengkelList(bengkels: bengkels);
              },
            ),
    );
  }
}

class _BengkelList extends StatelessWidget {
  const _BengkelList({required this.bengkels});
  final List<Bengkel> bengkels;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: bengkels.length,
      separatorBuilder: (_, __) => const Divider(height: 0),
      itemBuilder: (_, i) {
        final b = bengkels[i];
        return ListTile(
          leading: const Icon(Icons.car_repair),
          title: Text(b.name),
          subtitle: Text(
            '${b.distanceKm.toStringAsFixed(2)} KM • '
            '${b.rating != null ? '★ ${b.rating!.toStringAsFixed(1)}' : 'Tanpa rating'}'
            '${b.openNow == true ? ' • Buka' : (b.openNow == false ? ' • Tutup' : '')}'
            '${b.vicinity != null ? '\n${b.vicinity}' : ''}',
          ),
          isThreeLine: b.vicinity != null,
          trailing: const Icon(Icons.directions),
          onTap: () => _openInMaps(b),
        );
      },
    );
  }
}

class _BengkelMap extends StatefulWidget {
  const _BengkelMap({
    required this.bengkels,
    required this.centerLat,
    required this.centerLng,
  });
  final List<Bengkel> bengkels;
  final double centerLat;
  final double centerLng;

  @override
  State<_BengkelMap> createState() => _BengkelMapState();
}

class _BengkelMapState extends State<_BengkelMap> {
  GoogleMapController? _controller;

  @override
  Widget build(BuildContext context) {
    final markers = <Marker>{
      Marker(
        markerId: const MarkerId('me'),
        position: LatLng(widget.centerLat, widget.centerLng),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
        infoWindow: const InfoWindow(title: 'Lokasi Anda'),
      ),
      ...widget.bengkels.map(
        (b) => Marker(
          markerId: MarkerId(b.placeId),
          position: LatLng(b.lat, b.lng),
          infoWindow: InfoWindow(
            title: b.name,
            snippet: '${b.distanceKm.toStringAsFixed(2)} KM',
            onTap: () => _openInMaps(b),
          ),
        ),
      ),
    };

    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: LatLng(widget.centerLat, widget.centerLng),
        zoom: 13,
      ),
      markers: markers,
      myLocationEnabled: true,
      onMapCreated: (c) => _controller = c,
    );
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
}

Future<void> _openInMaps(Bengkel b) async {
  final uri = Uri.parse(
    'https://www.google.com/maps/search/?api=1&query=${b.lat},${b.lng}&query_place_id=${b.placeId}',
  );
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

class _MissingKeyState extends StatelessWidget {
  const _MissingKeyState();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(24),
      child: Center(
        child: Text(
          'PLACES_API_KEY belum dikonfigurasi.\n\n'
          'Jalankan aplikasi dengan:\n'
          'flutter run --dart-define=PLACES_API_KEY=YOUR_KEY '
          '--dart-define=MAPS_API_KEY=YOUR_KEY',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
