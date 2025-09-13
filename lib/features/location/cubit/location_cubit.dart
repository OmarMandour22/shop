import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../data/repo/location_repo.dart';
import 'location_state.dart';

class LocationCubit extends Cubit<LocationState> {
  LocationCubit(this.repo) : super(LocationInitial());

  static LocationCubit get(context) => BlocProvider.of(context);

  final LocationRepo repo;
  final Completer<GoogleMapController> controller = Completer<GoogleMapController>();

  Set<Marker> markers = {};

  /// ✅ جلب الموقع الحالي + العنوان
  Future<void> getLocation() async {
    emit(LocationLoading());

    final response = await repo.getLocation();

    response.fold(
          (error) => emit(LocationError(error)),
          (data) {
        final position = data["position"];
        final address = data["address"] as String;

        final latLng = LatLng(position.latitude, position.longitude);

        markers.clear();
        markers.add(Marker(
          markerId: const MarkerId("current"),
          position: latLng,
        ));

        emit(LocationSuccess(latLng, address));

        _moveCamera(latLng);
      },
    );
  }

  /// ✅ تغيير الموقع من الخريطة
  Future<void> changeLocation(LatLng newLocation) async {
    markers.clear();
    markers.add(
      Marker(
        markerId: const MarkerId("new"),
        position: newLocation,
      ),
    );

    // نحول الإحداثيات لعنوان نصي
    final address = await repo.getAddressFromLatLng(
      newLocation.latitude,
      newLocation.longitude,
    );

    emit(LocationSuccess(newLocation, address));

    _moveCamera(newLocation);
  }

  /// ✅ تحريك الكاميرا
  Future<void> _moveCamera(LatLng target) async {
    if (controller.isCompleted) {
      final mapController = await controller.future;
      mapController.animateCamera(CameraUpdate.newLatLngZoom(target, 15));
    }
  }
}
