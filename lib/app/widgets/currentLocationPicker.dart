import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';

class CurrentLocationPicker extends StatelessWidget {
  final String hintText;
  final ValueChanged<String> onAddressChanged; // Callback with address string
  final double iconSize;

  CurrentLocationPicker({
    Key? key,
    required this.hintText,
    required this.onAddressChanged, // Changed to accept address as a string
    this.iconSize = 24.0, // default size for the icon
  }) : super(key: key);

  RxBool isLoading = false.obs;

  // Function to determine if location services are enabled
  Future<bool> _handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are not enabled, prompt the user to enable it in settings
      await Geolocator.openLocationSettings(); // Open location settings
      return false;
    }


    // Check if app has location permissions
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      // Request location permission
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Permissions are denied forever, open app settingsA
      MySnackBar.showToast(message: 'Please allow location from settings.');
      // await Geolocator.openAppSettings(); // Navigate to app settings
      return false;
    }

    return true;
  }

  // Function to get current location and convert it to an address
  Future<void> _getCurrentLocation() async {
    isLoading.value = true;
    final hasPermission = await _handleLocationPermission();
    if (!hasPermission) {
      // Handle the case where location permissions are not granted
      print("Location permissions are not granted");
      isLoading.value = false;
      return;
    }

    try {
      // Get the current location
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      print(
          "Current Location: Latitude: ${position.latitude}, Longitude: ${position.longitude}");

      // Convert the latitude and longitude to an address
      List<Placemark> placemarks =
      await placemarkFromCoordinates(position.latitude, position.longitude);

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        String address =
            "${place.street}, ${place.locality}, ${place.postalCode}, ${place.country}";

        print("Address: $address");

        // Pass the address to the callback
        onAddressChanged(address);
        isLoading.value = false;

        // Pass the address to the parent widget
      }
    } catch (e) {
      print("Error getting current location or address: $e");
      isLoading.value = false;
    }
  }
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return InkWell(
      onTap: ()async{
        await _getCurrentLocation(); // Call the function to get the location and address
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: width * 0.02),
        width: width,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          border: const Border(
            bottom: BorderSide(
              color: AppColor.appColorPink,
              width: 1.1,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 0,
              blurRadius: 1,
              offset: const Offset(0, 3), // changes position of shadow
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Obx(() => isLoading.value
                ? Center(
              child: SizedBox(
                width: width * 0.05,
                height: width * 0.05,
                child: const CircularProgressIndicator(
                  strokeWidth: 1.8,
                ),
              ),
            )
                : SizedBox(
              width: width * 0.7,
              child: MySubHeadingText(
                text: hintText,
                color: hintText == "Location" ? Colors.grey : Colors.black,
                fontSize: width * 0.035,
                fontWeight: FontWeight.w500,
                textAlign: TextAlign.start,
              ),
            )),
            Icon(
              Icons.my_location,
              size: iconSize,
            ),
            // IconButton(
            //   onPressed: () async {
            //     await _getCurrentLocation(); // Call the function to get the location and address
            //   },
            //   icon: Icon(
            //     Icons.my_location,
            //     size: iconSize,
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}

// import 'package:ability_amore/app/utils/constants/application_colors.dart';
// import 'package:ability_amore/app/utils/customeText/myText.dart';
// import 'package:flutter/material.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:get/get.dart';
//
// class CurrentLocationPicker extends StatelessWidget {
//   final String hintText;
//   final ValueChanged<String> onAddressChanged; // Callback with address string
//   final double iconSize;
//
//   CurrentLocationPicker({
//     Key? key,
//     required this.hintText,
//     required this.onAddressChanged, // Changed to accept address as a string
//     this.iconSize = 24.0, // default size for the icon
//   }) : super(key: key);
//
//   RxBool isLoading = false.obs;
//
//   // Function to determine if location services are enabled
//   Future<bool> _handleLocationPermission() async {
//     bool serviceEnabled;
//     LocationPermission permission;
//
//     // Check if location services are enabled
//     serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       // Location services are not enabled
//       return false;
//     }
//
//     // Check if app has location permissions
//     permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       // Request location permission
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         return false;
//       }
//     }
//
//     if (permission == LocationPermission.deniedForever) {
//       return false;
//     }
//
//     return true;
//   }
//
//   // Function to get current location and convert it to an address
//   Future<void> _getCurrentLocation() async {
//     isLoading.value = true;
//     final hasPermission = await _handleLocationPermission();
//     if (!hasPermission) {
//       // Handle the case where location permissions are not granted
//       print("Location permissions are not granted");
//       return;
//     }
//
//     try {
//       // Get the current location
//       Position position = await Geolocator.getCurrentPosition(
//           desiredAccuracy: LocationAccuracy.high);
//
//       print(
//           "Current Location: Latitude: ${position.latitude}, Longitude: ${position.longitude}");
//
//       // Convert the latitude and longitude to an address
//       List<Placemark> placemarks =
//           await placemarkFromCoordinates(position.latitude, position.longitude);
//
//       if (placemarks.isNotEmpty) {
//         Placemark place = placemarks[0];
//         String address =
//             "${place.street}, ${place.locality}, ${place.postalCode}, ${place.country}";
//
//         print("Address: $address");
//
//         // Pass the address to the callback
//         onAddressChanged(address);
//         isLoading.value = false;
//
//         // Pass the address to the parent widget
//       }
//     } catch (e) {
//       print("Error getting current location or address: $e");
//       isLoading.value = false;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.sizeOf(context).height;
//     var width = MediaQuery.sizeOf(context).width;
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: width * 0.02),
//       width: width,
//       height: 50,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: const Border(
//           bottom: BorderSide(
//             color: AppColor.appColorPink,
//             width: 1.1,
//           ),
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.2),
//             spreadRadius: 0,
//             blurRadius: 1,
//             offset: const Offset(0, 3), // changes position of shadow
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Obx(() => isLoading.value
//               ? Center(
//                   child: SizedBox(
//                     width: width * 0.05,
//                     height: width * 0.05,
//                     child: const CircularProgressIndicator(
//                       strokeWidth: 1.8,
//                     ),
//                   ),
//                 )
//               : SizedBox(
//                   width: width * 0.7,
//                   child: MySubHeadingText(
//                     text: hintText,
//                     color: hintText == "Location" ? Colors.grey : Colors.black,
//                     fontSize: width * 0.035,
//                     fontWeight: FontWeight.w500,
//                     textAlign: TextAlign.start,
//                   ),
//                 )),
//           IconButton(
//             onPressed: () async {
//               await _getCurrentLocation(); // Call the function to get the location and address
//             },
//             icon: Icon(
//               Icons.my_location,
//               size: iconSize,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
