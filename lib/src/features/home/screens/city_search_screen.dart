import 'package:cityapp/src/features/home/cubit/home_cubit.dart';
import 'package:cityapp/src/features/home/cubit/home_state.dart';
import 'package:cityapp/src/features/home/widgets/floating_card_widget.dart';
import 'package:cityapp/src/features/home/widgets/glass_search_bar_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:toastification/toastification.dart';

class CitySearchScreen extends StatefulWidget {
  const CitySearchScreen({super.key});

  @override
  State<CitySearchScreen> createState() => _CitySearchScreenState();
}

class _CitySearchScreenState extends State<CitySearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  late GoogleMapController googleMapController;

  @override
  void dispose() {
    _searchController.dispose();
    googleMapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(right: 40),
        child: IconButton.filled(
            onPressed: () {
              googleMapController.animateCamera(CameraUpdate.newCameraPosition(
                  CameraPosition(
                      zoom: 15, target: LatLng(41.2965909, 69.2758336))));
            },
            icon: Icon(Icons.location_on)),
      ),
      body: BlocConsumer<HomeCubit, HomeState>(listener: (context, state) {
        if (state is HomeErrorState) {
          toastification.show(
              type: ToastificationType.error, title: Text(state.errorText));
        }
      }, builder: (context, state) {
        return Stack(
          children: [
            SizedBox(
              height: double.infinity,
              width: double.infinity,
              child: GoogleMap(
                  onMapCreated: (controller) {
                    googleMapController = controller;
                  },
                  initialCameraPosition: CameraPosition(
                      zoom: 15, target: LatLng(41.2965909, 69.2758336))),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16.0, vertical: 8.0),
                  child: Column(
                    children: [
                      GlassSearchBar(
                        isLoading: state is HomeLoadingState,
                        controller: _searchController,
                        onChanged: (v) {
                          if (v.length > 4) {
                            context.read<HomeCubit>().searchCity(input: v);
                          }
                        },
                      ),
                      state is HomeLoadedState &&
                              (state.city?.data != null &&
                                  state.city!.data.isNotEmpty)
                          ? Container(
                              margin: const EdgeInsets.only(top: 8),
                              decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.9),
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.05),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    )
                                  ]),
                              child: ListTile(
                                leading:
                                    const Icon(CupertinoIcons.location_solid),
                                title: Text(
                                    state.city?.data.first.name ?? "No city"),
                                subtitle: Text(
                                    "${state.city?.data.first.countryCode ?? ''} * ${state.city?.data.first.stateCode ?? ''}"),
                                onTap: () {},
                              ),
                            )
                          : SizedBox()
                    ],
                  ),
                ),
              ),
            ),
            AnimatedPositioned(
              duration: Duration(milliseconds: 400),
              curve: Curves.decelerate,
              bottom: state is HomeLoadedState ? 100 : -200,
              left: 16,
              right: 16,
              child: state is HomeLoadedState
                  ? FloatingInfoCard(
                      onShowMapBosilganda: () {
                        googleMapController.animateCamera(
                            CameraUpdate.newCameraPosition(CameraPosition(
                                zoom: 15,
                                target: LatLng(
                                    double.parse(
                                        state.city!.data.first.latitude),
                                    double.parse(
                                        state.city!.data.first.longitude)))));
                      },
                      cityData: state.city,
                    )
                  : SizedBox(),
            ),
          ],
        );
      }),
    );
  }
}