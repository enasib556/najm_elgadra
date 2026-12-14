import 'dart:async';

import 'package:geolocator/geolocator.dart';

enum LocationFailure { serviceDisabled, denied, deniedForever, timeout, mocked, unknown }

/// Device position or the reason it could not be read.
class LocationFix {
  final double? lat;
  final double? lng;
  final double accuracy;
  final LocationFailure? failure;

  const LocationFix.ok(double this.lat, double this.lng, this.accuracy) : failure = null;

  const LocationFix.failed(LocationFailure this.failure) : lat = null, lng = null, accuracy = 0;

  bool get ok => failure == null;
}

/// Thin wrapper over geolocator (Android + iOS): service, permission, fix.
class LocationService {
  Future<LocationFix> current() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return const LocationFix.failed(LocationFailure.serviceDisabled);
      }
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) perm = await Geolocator.requestPermission();
      if (perm == LocationPermission.denied) return const LocationFix.failed(LocationFailure.denied);
      if (perm == LocationPermission.deniedForever) {
        return const LocationFix.failed(LocationFailure.deniedForever);
      }
      final p = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high, timeLimit: Duration(seconds: 20)),
      );
      if (p.isMocked) return const LocationFix.failed(LocationFailure.mocked);
      return LocationFix.ok(p.latitude, p.longitude, p.accuracy);
    } on TimeoutException {
      return const LocationFix.failed(LocationFailure.timeout);
    } catch (_) {
      return const LocationFix.failed(LocationFailure.unknown);
    }
  }

  /// Opens the system screen that fixes [f] (GPS toggle or app permissions).
  Future<void> openSettings(LocationFailure f) =>
      f == LocationFailure.serviceDisabled ? Geolocator.openLocationSettings() : Geolocator.openAppSettings();

  double distance(double lat1, double lng1, double lat2, double lng2) =>
      Geolocator.distanceBetween(lat1, lng1, lat2, lng2);
}
