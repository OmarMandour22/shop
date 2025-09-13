import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationRepo {
  /// ✅ إرجاع الإحداثيات + العنوان
  Future<Either<String, Map<String, dynamic>>> getLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever ||
          permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied');
      }

      Position position = await Geolocator.getCurrentPosition();

      List<Placemark> placemarks =
      await placemarkFromCoordinates(position.latitude, position.longitude);

      String address = "";
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        address =
        "${place.street}, ${place.locality}, ${place.administrativeArea}, ${place.country}";
      }

      return Right({
        "position": position,
        "address": address,
      });
    } catch (e) {
      return Left(e.toString());
    }
  }

  /// ✅ إرجاع العنوان فقط من lat/lng
  Future<String> getAddressFromLatLng(double lat, double lng) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        return "${place.street}, ${place.locality}, ${place.administrativeArea}, ${place.country}";
      }
      return "Unknown location";
    } catch (e) {
      return "Error: ${e.toString()}";
    }
  }
}
