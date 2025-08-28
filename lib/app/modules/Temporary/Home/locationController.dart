import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

class LocationController extends GetxController {
  var currentUserPosition = Rx<Position?>(null);
  var isGlobalSearch = false.obs;
  var isLoading = false.obs;


  Future<List<Map<String, dynamic>>> filterUsers(List<Map<String, dynamic>> usersData) async {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    if (currentUserId != null) {
      usersData = usersData.where((u) => u['uid'] != currentUserId).toList();
    }

    // Global search → just filter by profile photo
    if (isGlobalSearch.value) {
      return usersData.where((u) =>
      u['profilePhotoUrls'] != null && u['profilePhotoUrls'].isNotEmpty
      ).toList();
    }

    // Nearby search
    final List<Map<String, dynamic>?> processed = await Future.wait(
      usersData.map((user) async {
        final hasProfile = (user['profilePhotoUrls'] != null &&
            user['profilePhotoUrls'].isNotEmpty);
        if (!hasProfile) return null;

        double? lat ;
        double? lng ;

        // If missing lat/lng → geocode their `location`

          if (user['location'] != null && user['location'].toString().isNotEmpty) {
            final coords = await getCoordinatesFromAddress(user['location']);
            if (coords != null) {
              lat = coords['latitude'];
              lng = coords['longitude'];
            }
          }



        if (lat == null || lng == null) return null;
        if (currentUserPosition.value?.latitude == null || currentUserPosition.value?.longitude == null) {
          // _handleLocationPermission();
          return null;
        };

        final distance = calculateDistance(
          currentUserPosition.value!.latitude,
          currentUserPosition.value!.longitude,
          lat,
          lng,
        );

        const double searchRadius = 50.0; // km
        if (distance > searchRadius) return null;

        return user;
      }),
    );

    return processed.whereType<Map<String, dynamic>>().toList();
  }

  @override
  void onInit() {
    super.onInit();
    _initLocation();
  }

  Future<void> _initLocation() async {
    currentUserPosition.value = await getCurrentUserLocation();

    if (currentUserPosition.value == null) {
      await updateGlobalSearch();
      isGlobalSearch.value = true;
    } else {
      isGlobalSearch.value = false;
    }
  }

  Future<void> updateGlobalSearch() async {
    try {
      String? userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId != null) {
        DocumentReference userPreferencesRef =
        FirebaseFirestore.instance.collection('match_preferences').doc(userId);
        await userPreferencesRef.update({'isGlobalSearch': true});
        print("Global search enabled successfully.");
      }
    } catch (e) {
      print("Error updating global search: $e");
    }
  }

  Future<bool> _handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;
    isLoading.value = true;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      isLoading.value = false;
      return false;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        isLoading.value = false;
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      isLoading.value = false;
      return false;
    }

    return true;
  }
  Future<Map<String, double>?> getCoordinatesFromAddress(String address) async {
    print(address);
    print("####################################################");
    final response = await http.get(Uri.parse(
        'https://maps.googleapis.com/maps/api/geocode/json?key=AIzaSyCx-cGRGxdiU0cYI0q5TdWvATXEsIXUYFY&address=$address'));
    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      if (json['status'] == 'OK' && json['results'].isNotEmpty) {
        final lat = json['results'][0]['geometry']['location']['lat'];
        final lng = json['results'][0]['geometry']['location']['lng'];
        return {'latitude': lat, 'longitude': lng};
      } else {
        print('No results found for the address: $address');
      }
    } else {
      print('Failed to fetch coordinates: ${response.statusCode}');
    }

    return null;
  }

  Future<Position?> getCurrentUserLocation() async {
    final hasPermission = await _handleLocationPermission();
    if (!hasPermission) {
      print("Location permissions are not granted");
      return null;
    }
    try {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      print("Current Location: ${position.latitude}, ${position.longitude}");
      return position;
    } catch (e) {
      print("Error getting location: $e");
      return null;
    } finally {
      isLoading.value = false;
    }
  }

  double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    const earthRadius = 6371; // km
    double dLat = _degreesToRadians(lat2 - lat1);
    double dLon = _degreesToRadians(lon2 - lon1);

    double a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_degreesToRadians(lat1)) *
            cos(_degreesToRadians(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);

    double c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadius * c;
  }

  double _degreesToRadians(double deg) => deg * (pi / 180);
}
