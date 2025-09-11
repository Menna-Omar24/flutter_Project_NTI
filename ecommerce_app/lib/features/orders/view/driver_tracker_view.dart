import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../map/cubit/location_cubit/location_cubit.dart';
import '../../map/cubit/location_cubit/location_state.dart';

class DriverTrackerView extends StatelessWidget {
  final double driverLat;
  final double driverLng;

  const DriverTrackerView({
    super.key,
    required this.driverLat,
    required this.driverLng,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LocationCubit()..getLocation(),
      child: Scaffold(
        appBar: AppBar(title: const Text("Track Driver")),
        body: BlocBuilder<LocationCubit, LocationState>(
          builder: (context, state) {
            if (state is LocationLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is LocationSuccess) {
              final userLatLng = state.latLng;
              final driverLatLng = LatLng(driverLat, driverLng);

              final markers = {
                Marker(
                  markerId: const MarkerId("user"),
                  position: userLatLng,
                  infoWindow: const InfoWindow(title: "Your Location"),
                ),
                Marker(
                  markerId: const MarkerId("driver"),
                  position: driverLatLng,
                  infoWindow: const InfoWindow(title: "Driver"),
                  icon: BitmapDescriptor.defaultMarkerWithHue(
                      BitmapDescriptor.hueBlue),
                ),
              };

              return GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: driverLatLng,
                  zoom: 12,
                ),
                markers: markers,
                myLocationEnabled: true,
              );
            } else if (state is LocationError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
