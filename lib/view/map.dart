import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:physio/constants/colors.dart';
import 'package:physio/controller/doctorslist.dart';
import 'package:physio/controller/map.dart';
import 'package:physio/widgets/main_button.dart';
import 'package:physio/widgets/p_appbar.dart';
import 'package:provider/provider.dart';

class AppMap extends StatelessWidget {
  const AppMap({super.key});

  @override
  Widget build(BuildContext context) {
    Timer? debounce;
    var mapcontroller = context.watch<MapController>();
    return Scaffold(
        appBar: pAppbar("Choose your Location", true),
        body: Stack(children: [
          GoogleMap(
              zoomGesturesEnabled: true,
              zoomControlsEnabled: false,
              markers: <Marker>{
                Marker(
                    draggable: false,
                    markerId: const MarkerId('1'),
                    position: LatLng(mapcontroller.lat, mapcontroller.lon),
                    infoWindow: const InfoWindow(title: 'My Position'))
              },
              mapType: MapType.normal,
              myLocationEnabled: true,
              initialCameraPosition: CameraPosition(
                  target: LatLng(mapcontroller.lat, mapcontroller.lon),
                  zoom: 15),
              onMapCreated: (GoogleMapController controller) {
                mapcontroller.onMapCreated(controller);
              },
              myLocationButtonEnabled: false,
              onTap: (_) => mapcontroller.changeLocation(
                  latitude: _.latitude, longitude: _.longitude)),
          Positioned(
              child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(10),
                  child: TextField(
                      controller: mapcontroller.searchcontroller,
                      keyboardType: TextInputType.multiline,
                      style:
                          const TextStyle(fontSize: 15, decorationThickness: 0),
                      cursorColor: AppColors.black,
                      onChanged: (data) {
                        if (debounce?.isActive ?? false) {
                          debounce!.cancel();
                        }
                        debounce = Timer(const Duration(milliseconds: 100), () {
                          mapcontroller.searchLocation();
                        });
                      },
                      decoration: InputDecoration(
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                  color: AppColors.lightgreen, width: 2)),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                  color: AppColors.lightgreen, width: 2)),
                          contentPadding:
                              const EdgeInsets.symmetric(horizontal: 5),
                          isDense: true,
                          hintText: 'Search your location',
                          hintStyle: const TextStyle(
                              color: Colors.black26, fontSize: 15),
                          prefixIcon: Container(
                              padding: const EdgeInsets.all(15),
                              width: 15,
                              child: const Icon(Icons.search)))))),
          Positioned(
              bottom: 90,
              right: 20,
              child: InkWell(onTap:()=> mapcontroller.getCurrentLocation(),
                child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(color: Colors.blue, width: 3)),
                    child: const Icon(Icons.location_searching_sharp,
                        color: Colors.blue, size: 30))
              ))
        ]),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Container(
            color: Colors.white,
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Location : ${mapcontroller.city} "),
                  PButton(
                      width: 150,
                      ontap: () {
                        context.read<DoctorsListController>().changePosition(
                            mapcontroller.lat, mapcontroller.lon);
                        Get.back();
                      },
                      label: "Confirm")
                ])));
  }
}
