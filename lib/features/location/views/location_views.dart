import 'package:ecommers_app/features/location/cubit/location_cubit.dart';
import 'package:ecommers_app/features/location/cubit/location_state.dart';
import 'package:ecommers_app/features/location/data/repo/location_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationView extends StatelessWidget {
  const LocationView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LocationCubit(LocationRepo())..getLocation(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Location'),
          backgroundColor: Colors.grey,
        ),
        body: BlocBuilder<LocationCubit, LocationState>(
          builder: (context, state) {
            if (state is LocationLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is LocationSuccess) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      state.address,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: GoogleMap(
                      onTap: (latLng) {
                        LocationCubit.get(context).changeLocation(latLng);
                      },
                      initialCameraPosition: CameraPosition(
                        target: state.latLng,
                        zoom: 14,
                      ),
                      myLocationEnabled: true,
                      markers: LocationCubit.get(context).markers,
                      onMapCreated: (controller) {
                        if (!LocationCubit.get(context).controller.isCompleted) {
                          LocationCubit.get(context).controller.complete(controller);
                        }
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(
                          context,
                          {
                            "lat": state.latLng.latitude,
                            "lng": state.latLng.longitude,
                            "address": state.address,
                          },
                        );
                      },
                      child: const Text('تأكيد العنوان'),
                    ),
                  ),
                ],
              );
            } else if (state is LocationError) {
              return Center(child: Text(state.message));
            } else {
              return const SizedBox();
            }
          },
        ),
      ),
    );
  }
}
