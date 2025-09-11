import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../core/helper/navigation.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_color.dart';
import '../../../core/utils/app_padding.dart';
import '../../../core/utils/app_route.dart';
import '../../../core/utils/app_string.dart';
import '../../../core/utils/app_text_style.dart';
import '../../../core/widgets/custom_elevated_button.dart';
import '../../../core/widgets/custom_svg_wrapper.dart';
import '../cubit/location_cubit/location_cubit.dart';
import '../cubit/location_cubit/location_state.dart';

class LocationView extends StatelessWidget {
  static const String id = AppRoute.location;
  const LocationView({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController searchController = TextEditingController();
    return BlocProvider(
        create: (context) => LocationCubit()..getLocation(),
        child: Scaffold(
          appBar: AppBar(
            title: Text(AppString.location, style: AppTextStyle.fs32Fw600CBl),
            centerTitle: true,
            backgroundColor: AppColor.lightWhite,
          ),
          body: BlocBuilder<LocationCubit, LocationState>(
              builder: (context, state)
              {
                if(state is LocationLoading)
                {
                  return Center(child: CircularProgressIndicator(),);
                }
                else if(state is LocationSuccess)
                {
                  return Column(

                    children:
                    [
                      Padding(
                        padding: AppPadding.defaultPadding,
                        child: TextFormField(
                          controller: searchController,
                          style: AppTextStyle.fs17Fw400CB,
                          decoration: InputDecoration(
                            hintText: 'Search ...',
                            hintStyle: AppTextStyle.fs17Fw400CB,
                            filled: true,
                            fillColor: AppColor.lightGrey,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.r),
                              borderSide: BorderSide.none,
                            ),
                            prefixIcon: IconButton(
                              onPressed: null,
                              icon: CustomSvgWrapper(svgPath: AppAssets.profile),
                            ),
                          ),
                        ),
                      ),
                      Text('${state.latLng.latitude} , ${state.latLng.longitude}'),
                      // ElevatedButton(onPressed: , child: Text('Current')),
                      SizedBox(height: 20,),
                      Expanded(
                        child: Stack(
                          children: [
                            GoogleMap(
                              polylines: {
                                Polyline(
                                    polylineId: PolylineId('1'),
                                    points: [
                                      LatLng(state.latLng.latitude, state.latLng.longitude),
                                      LatLng(state.latLng.latitude+0.2, state.latLng.longitude+0.2),
                                    ]
                                )
                              },
                              onTap: LocationCubit.get(context).changeLocation,
                              initialCameraPosition: CameraPosition(
                                target: LatLng(state.latLng.latitude, state.latLng.longitude),
                                zoom: 5,
                              ),
                              myLocationEnabled: true,
                              markers: LocationCubit.get(context).markers,
                            ),
                            Positioned(
                              bottom: 28.h,
                              left: 133.w,
                              child: CustomElevatedButton(
                                onPressed: () => Navigation.goTo(
                                  context,
                                  LocationView(),
                                  type: NavigationType.pushReplacement,
                                ),
                                textEleBtn: AppString.getStarted,
                              ),
                            ),
                          ],
                        ),

                      ),
                    ],
                  );
                }
                else if(state is LocationError)
                {
                  return Text(state.message);
                }
                else
                {
                  return SizedBox();
                }
              }
          ),
        ));
  }
}

