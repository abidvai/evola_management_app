import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:evola/constants/app_colors.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:evola/utils.dart' as utils;
import 'package:shared_preferences/shared_preferences.dart';

class GoogleMapSearchModel {
  String description;
  String placeId;

  GoogleMapSearchModel({required this.description, required this.placeId});
}

class GoogleMapLocation {
  String name;
  String placeId;
  LatLng position;

  GoogleMapLocation({
    required this.position,
    required this.name,
    required this.placeId,
  });
}

class GoogleMapScreen extends StatefulWidget {
  final LatLng? initialPosition;
  final bool withScaffold;
  final String apiKey;
  final bool canSelectLocation;
  final void Function(GoogleMapLocation)? onLocationSelect;

  const GoogleMapScreen({
    super.key,
    required this.apiKey,
    this.initialPosition,
    this.withScaffold = true,
    this.onLocationSelect,
    this.canSelectLocation = true,
  });

  @override
  State<GoogleMapScreen> createState() => _GoogleMapScreenState();
}

class _GoogleMapScreenState extends State<GoogleMapScreen> {

  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  static const LatLng _kGooglePlex = LatLng(
    37.42796133580664,
    -122.085749655962,
  );

  late CameraPosition _initialPosition;

  @override
  void initState() {
    super.initState();

    if (widget.initialPosition != null) {
      _initialPosition = CameraPosition(
        target: widget.initialPosition!,
        zoom: 14.4746,
      );

      _handleTap(widget.initialPosition!);
    } else {
      _initialPosition = CameraPosition(target: _kGooglePlex, zoom: 14.4746);
    }


  }

  bool _gettingMyLocation = false;

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location api_services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      debugPrint('');
      debugPrint('Location api_services are disabled.');
      debugPrint('');
      return;
    }

    // Check permission status
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      debugPrint('');
      debugPrint(
        'Location permissions are permanently denied. Please enable them from settings.',
      );
      debugPrint('');
      return;
    }

    setState(() {
      _gettingMyLocation = true;
    });

    // If everything is good, get the current position
    Position position = await Geolocator.getCurrentPosition(
      locationSettings: AndroidSettings(accuracy: LocationAccuracy.high),
    );

    debugPrint('');
    debugPrint(
      'Latitude: ${position.latitude}, Longitude: ${position.longitude}',
    );
    debugPrint('');

    final GoogleMapController controller = await _controller.future;

    await controller.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          bearing: 0,
          target: LatLng(position.latitude, position.longitude),
          zoom: 15,
        ),
      ),
    );

    markers.clear(); // If you want only one marker at a time
    markers.add(
      Marker(
        markerId: MarkerId(position.hashCode.toString()),
        position: LatLng(position.latitude, position.longitude),
        infoWindow: InfoWindow(
          title: 'Selected Location',
          snippet: '${position.latitude}, ${position.longitude}',
        ),
      ),
    );

    setState(() {
      _selectedPlaceDetails = null;
      _selectedPosition = LatLng(position.latitude, position.longitude);
    });

    //Get the place id
    final placeId = await getPlaceIdFromLatLng(
      position.latitude,
      position.longitude,
    );

    if (placeId == null) return;

    //Get the place details
    final details = await getPlaceDetails(placeId);
    if (details == null) return;

    setState(() {
      _selectedPlaceDetails = details;
    });

    setState(() {
      _gettingMyLocation = false;
    });
  }

  Set<Marker> markers = {};

  // This method handles the tap event on the map
  void _handleTap(LatLng tappedPoint) async {
    setState(() {
      _searchFocused = false;
      markers.clear(); // If you want only one marker at a time
      markers.add(
        Marker(
          markerId: MarkerId(tappedPoint.toString()),
          position: tappedPoint,
          infoWindow: InfoWindow(
            title: 'Selected Location',
            snippet: '${tappedPoint.latitude}, ${tappedPoint.longitude}',
          ),
        ),
      );
    });

    setState(() {
      _selectedPlaceDetails = null;
      _selectedPosition = LatLng(tappedPoint.latitude, tappedPoint.longitude);
    });

    print('');
    print('Latitude');
    print(tappedPoint.latitude);
    print('Long');
    print(tappedPoint.longitude);
    print('');

    //Get the place id
    final placeId = await getPlaceIdFromLatLng(
      tappedPoint.latitude,
      tappedPoint.longitude,
    );

    if (placeId == null) return;

    //Get the place details
    final details = await getPlaceDetails(placeId);
    if (details == null) return;

    setState(() {
      _selectedPlaceDetails = details;
    });
  }

  Future<List<Map<String, dynamic>>?> fetchAutocompletePredictions(
    String input,
  ) async {
    final url = Uri.parse(
      'https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&key=${widget.apiKey}&types=geocode',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['status'] == 'OK') {
        List<Map<String, dynamic>> predictions = [];
        for (var prediction in data['predictions']) {
          predictions.add(prediction);
        }

        return predictions; // List of predictions
      } else {
        debugPrint('API Error: ${data['status']}');
        return null;
      }
    } else {
      return null;
    }
  }

  Future<Map<String, dynamic>?> getPlaceDetails(String placeId) async {
    final url = Uri.parse(
      'https://maps.googleapis.com/maps/api/place/details/json?place_id=$placeId&key=${widget.apiKey}',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['status'] == 'OK') {
        return data['result'];
      } else {
        print('API Error: ${data['status']}');
        return null;
      }
    } else {
      return null;
    }
  }

  Future<String?> getPlaceIdFromLatLng(double lat, double lng) async {
    final url = Uri.parse(
      'https://maps.googleapis.com/maps/api/geocode/json?latlng=$lat,$lng&key=${widget.apiKey}',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['status'] == 'OK' && data['results'].isNotEmpty) {
        final placeId = data['results'][0]['place_id'];
        return placeId;
      }
    }

    return null;
  }

  String _googleMapPhotoUrl(String photoReference, {int maxWidth = 400}) {
    return 'https://maps.googleapis.com/maps/api/place/photo?maxwidth=$maxWidth&photoreference=$photoReference&key=${widget.apiKey}';
  }

  Map<String, dynamic>? _selectedPlaceDetails;
  LatLng? _selectedPosition;

  void _handleSearchSelect(GoogleMapSearchModel item) async {
    _searchController.clear();
    _searchResults.clear();
    _searchFocusNode.unfocus();
    setState(() {
      _searchFocused = false;
    });

    final details = await getPlaceDetails(item.placeId);
    if (details == null) return;

    setState(() {
      _selectedPlaceDetails = details;
    });

    final location = details['geometry']['location'];
    setState(() {
      _selectedPosition = LatLng(location['lat'], location['lng']);
    });

    final SharedPreferences localStorage =
        await SharedPreferences.getInstance();

    List<dynamic> str = jsonDecode(
      localStorage.getString('google-map-location-search-history') ?? '[]',
    );

    List<Map<String, dynamic>> history = List<Map<String, dynamic>>.from(str);

    history.removeWhere((element) => element['placeId'] == item.placeId);
    history.add({'placeId': item.placeId, 'description': item.description});

    localStorage.setString(
      'google-map-location-search-history',
      jsonEncode(history),
    );

    final GoogleMapController controller = await _controller.future;

    await controller.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(bearing: 0, target: _selectedPosition!, zoom: 15),
      ),
    );

    markers.clear();
    markers.add(
      Marker(
        markerId: MarkerId(item.placeId),
        position: LatLng(location['lat'], location['lng']),
        infoWindow: InfoWindow(
          title: 'Selected Location',
          snippet: '${location['lat']}, ${location['lng']}',
        ),
      ),
    );
  }

  final _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  bool _searchFocused = false;

  Timer? _searchDelayTimer;

  List<GoogleMapSearchModel> _searchResults = [];
  List<GoogleMapSearchModel> _searchHistory = [];

  void _handleSearch(String value) {
    _searchDelayTimer?.cancel();

    _searchDelayTimer = Timer(const Duration(milliseconds: 500), () async {
      if (value.isEmpty) {
        setState(() {
          _searchResults = [];
          _searchHistory = [];
        });

        final SharedPreferences localStorage =
            await SharedPreferences.getInstance();

        List<dynamic> str = jsonDecode(
          localStorage.getString('google-map-location-search-history') ?? '[]',
        );

        List<GoogleMapSearchModel> history =
            str.map((item) {
              return GoogleMapSearchModel(
                description: item['description'],
                placeId: item['placeId'],
              );
            }).toList();

        setState(() {
          _searchHistory = history;
        });
        return;
      }

      final autoComplete = await fetchAutocompletePredictions(value);
      if (autoComplete == null) return;

      setState(() {
        _searchResults =
            autoComplete.map((item) {
              return GoogleMapSearchModel(
                description: item['description'],
                placeId: item['place_id'],
              );
            }).toList();
      });
    });
  }

  String _searchIcon() {
    return '<?xml version="1.0" ?><svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><title/><path d="M20.56,18.44l-4.67-4.67a7,7,0,1,0-2.12,2.12l4.67,4.67a1.5,1.5,0,0,0,2.12,0A1.49,1.49,0,0,0,20.56,18.44ZM5,10a5,5,0,1,1,5,5A5,5,0,0,1,5,10Z" fill="#464646"/></svg>';
  }

  String _searchLocationIcon() {
    return '<?xml version="1.0" ?><svg viewBox="0 0 384 512" xmlns="http://www.w3.org/2000/svg"><path fill="#DB5C51" d="M192 0C85.97 0 0 85.97 0 192c0 77.41 26.97 99.03 172.3 309.7c9.531 13.77 29.91 13.77 39.44 0C357 291 384 269.4 384 192C384 85.97 298 0 192 0zM192 271.1c-44.13 0-80-35.88-80-80S147.9 111.1 192 111.1s80 35.88 80 80S236.1 271.1 192 271.1z"/></svg>';
  }

  String _gpsIcon() {
    return '<svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg"><path fill-rule="evenodd" clip-rule="evenodd" d="M12 1.25C12.4142 1.25 12.75 1.58579 12.75 2V3.28169C16.9842 3.64113 20.3589 7.01581 20.7183 11.25H22C22.4142 11.25 22.75 11.5858 22.75 12C22.75 12.4142 22.4142 12.75 22 12.75H20.7183C20.3589 16.9842 16.9842 20.3589 12.75 20.7183V22C12.75 22.4142 12.4142 22.75 12 22.75C11.5858 22.75 11.25 22.4142 11.25 22V20.7183C7.01581 20.3589 3.64113 16.9842 3.28169 12.75H2C1.58579 12.75 1.25 12.4142 1.25 12C1.25 11.5858 1.58579 11.25 2 11.25H3.28169C3.64113 7.01581 7.01581 3.64113 11.25 3.28169V2C11.25 1.58579 11.5858 1.25 12 1.25ZM12 4.75C7.99594 4.75 4.75 7.99594 4.75 12C4.75 16.0041 7.99594 19.25 12 19.25C16.0041 19.25 19.25 16.0041 19.25 12C19.25 7.99594 16.0041 4.75 12 4.75ZM12 9.75C10.7574 9.75 9.75 10.7574 9.75 12C9.75 13.2426 10.7574 14.25 12 14.25C13.2426 14.25 14.25 13.2426 14.25 12C14.25 10.7574 13.2426 9.75 12 9.75ZM8.25 12C8.25 9.92893 9.92893 8.25 12 8.25C14.0711 8.25 15.75 9.92893 15.75 12C15.75 14.0711 14.0711 15.75 12 15.75C9.92893 15.75 8.25 14.0711 8.25 12Z" fill="#999999"/></svg>';
  }

  Widget _myLocationWidget() {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      bottom: _selectedPlaceDetails == null ? 72.h : 150.h,
      right: 18.w,
      child: GestureDetector(
        onTap: _getCurrentLocation,
        child: Container(
          padding: EdgeInsets.all(10.r),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4.r),
            boxShadow: [
              BoxShadow(
                color: Color(0xFF242424).withValues(alpha: 0.15),
                spreadRadius: 5,
                blurRadius: 7,
                offset: const Offset(0, 3), // changes position of shadow
              ),
            ],
            color: Colors.white,
          ),
          child:
              _gettingMyLocation
                  ? SizedBox(
                    width: 24.w,
                    height: 24.w,
                    child: const CircularProgressIndicator(
                      color: AppColors.primary,
                      strokeWidth: 1.5,
                    ),
                  )
                  : SvgPicture.string(
                    _gpsIcon(),
                    width: 24.w,
                    height: 24.w,
                    color: AppColors.primary,
                  ),
        ),
      ),
    );
  }

  void _removeHistoryItem(GoogleMapSearchModel target) async {
    final SharedPreferences localStorage =
        await SharedPreferences.getInstance();

    setState(() {
      _searchHistory =
          _searchHistory
              .where((item) => item.placeId != target.placeId)
              .toList();
    });

    await localStorage.setString(
      'google-map-location-search-history',
      jsonEncode(
        _searchHistory.map((item) {
          return {'placeId': item.placeId, 'description': item.description};
        }).toList(),
      ),
    );
  }

  Widget _searchHistoryItemWidget(GoogleMapSearchModel item, int index) {
    return GestureDetector(
      onTap: () {
        _handleSearchSelect(item);
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.only(bottom: 12.h),
        decoration: BoxDecoration(
          border:
              index == _searchHistory.length - 1
                  ? null
                  : Border(
                    bottom: BorderSide(color: AppColors.hintText, width: 1.w),
                  ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(top: 3.h),
              child: Icon(Icons.history, size: 18.w),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                item.description,
                style: TextStyle(
                  color: Color(0xFF242424),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Padding(
              padding: EdgeInsets.only(top: 4.h),
              child: GestureDetector(
                onTap: () {
                  _removeHistoryItem(item);
                },
                child: Icon(Icons.close, color: AppColors.hintText, size: 16.w),
              ),
            ),
            SizedBox(width: 8.w),
          ],
        ),
      ),
    );
  }

  Widget _searchItemWidget(GoogleMapSearchModel item, int index) {
    return GestureDetector(
      onTap: () {
        _handleSearchSelect(item);
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.only(bottom: 12.h),
        decoration: BoxDecoration(
          border:
              index == _searchResults.length - 1
                  ? null
                  : Border(
                    bottom: BorderSide(color: AppColors.hintText, width: 1.w),
                  ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(top: 3.h),
              child: SvgPicture.string(
                _searchLocationIcon(),
                width: 18.w,
                height: 18.w,
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                item.description,
                style: TextStyle(
                  color: Color(0xFF242424),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _searchWidget() {
    return Align(
      alignment: Alignment.topCenter,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: _searchFocused ? 284.h : 48.h,
        margin: EdgeInsets.only(top: 32.h, left: 18.w, right: 18.w),
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6.r),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Color(0xFF242424).withValues(alpha: 0.15),
              spreadRadius: 5,
              blurRadius: 7,
              offset: const Offset(0, 3), // changes position of shadow
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 48.h,
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.string(
                    _searchIcon(),
                    width: 24.w,
                    height: 24.w,
                    color: AppColors.hintText,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: TextField(
                      onTap: () {
                        setState(() {
                          _searchFocused = true;
                        });
                        _handleSearch('');
                      },
                      onChanged: (value) async {
                        _handleSearch(value);
                      },
                      controller: _searchController,
                      focusNode: _searchFocusNode,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Search location',
                        contentPadding: EdgeInsets.all(0),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      _searchController.clear();
                      _searchResults.clear();
                      _searchFocusNode.unfocus();
                      setState(() {
                        _searchFocused = false;
                      });
                    },
                    child: Icon(
                      Icons.close,
                      color: AppColors.hintText,
                      size: 18.w,
                    ),
                  ),
                ],
              ),
            ),
            if (_searchResults.isNotEmpty)
              AnimatedContainer(
                duration: Duration(milliseconds: 300),
                height: _searchFocused ? (284 - 18 - 48).h : 0.h,
                margin: EdgeInsets.symmetric(horizontal: 12.w),
                child: SingleChildScrollView(
                  child: Column(
                    children:
                        _searchResults.asMap().entries.map((entry) {
                          int index = entry.key;
                          GoogleMapSearchModel item = entry.value;
                          return _searchItemWidget(item, index);
                        }).toList(),
                  ),
                ),
              ),
            if (_searchResults.isEmpty)
              AnimatedContainer(
                duration: Duration(milliseconds: 300),
                height: _searchFocused ? (284 - 18 - 48).h : 0.h,
                margin: EdgeInsets.symmetric(horizontal: 12.w),
                child: SingleChildScrollView(
                  child: Column(
                    children:
                        _searchHistory.asMap().entries.map((entry) {
                          int index = entry.key;
                          GoogleMapSearchModel item = entry.value;

                          return _searchHistoryItemWidget(item, index);
                        }).toList(),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    _searchDelayTimer?.cancel();
    super.dispose();
  }

  Widget _photoWidget(Map<String, dynamic> photo, void Function() onTap) {
    final double height = 100.h;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        width: (height * photo['width']) / photo['height'],
        margin: EdgeInsets.only(right: 8.w),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(4.r)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(4.r),
          child: CachedNetworkImage(
            imageUrl: _googleMapPhotoUrl(photo['photo_reference']),
            fit: BoxFit.cover,
            placeholder: (context, url) {
              return Container(
                height: height,
                width: (height * photo['width']) / photo['height'],
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _selectedPositionDetailsWidget() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: Color(0xFFFFFFFF),
          boxShadow: [
            BoxShadow(
              color: Color(0xFF242424).withValues(alpha: 0.15),
              spreadRadius: 5,
              blurRadius: 7,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 4.h),
                  child: SvgPicture.string(
                    _searchLocationIcon(),
                    width: 18.w,
                    height: 18.w,
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    '${_selectedPlaceDetails!['address_components'].map((e) => e['long_name']).join(', ')}',
                    style: TextStyle(
                      color: Color(0xFF242424),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(width: 8.w),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedPlaceDetails = null;
                    });
                  },
                  child: Padding(
                    padding: EdgeInsets.only(top: 4.h),
                    child: Icon(
                      Icons.close,
                      color: AppColors.hintText,
                      size: 18.w,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            if (_selectedPlaceDetails != null &&
                _selectedPlaceDetails!['photos'] != null)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ..._selectedPlaceDetails!['photos'].asMap().entries.map((
                      entry,
                    ) {
                      int index = entry.key;
                      final photo = entry.value;
                      return _photoWidget(photo, () {
                        utils.openImageViewer(
                          context: context,
                          index: index,
                          images: [
                            ..._selectedPlaceDetails!['photos'].map((item) {
                              return CachedNetworkImageProvider(
                                _googleMapPhotoUrl(item['photo_reference']),
                              );
                            }).toList(),
                          ],
                        );
                      });
                    }).toList(),
                  ],
                ),
              ),
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (widget.canSelectLocation)
                  GestureDetector(
                    onTap: () {
                      widget.onLocationSelect?.call(
                        GoogleMapLocation(
                          position: _selectedPosition!,
                          name: _selectedPlaceDetails!['address_components']
                              .map((e) => e['long_name'])
                              .join(', '),
                          placeId: _selectedPlaceDetails!['place_id'],
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.r),
                        color: AppColors.primary,
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 8.h,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Select',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          SvgPicture.string(
                            _gpsIcon(),
                            width: 24.w,
                            height: 24.w,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget buildWidget = SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        children: [
          GoogleMap(
            onTap: _handleTap,
            markers: markers,
            mapType: MapType.normal,
            zoomControlsEnabled: false,
            initialCameraPosition: _initialPosition,
            onMapCreated: (GoogleMapController controller) {
              _controller.complete(controller);
            },
          ),
          _searchWidget(),
          _myLocationWidget(),
          if (_selectedPlaceDetails != null) _selectedPositionDetailsWidget(),
        ],
      ),
    );

    if (widget.withScaffold) {
      return Scaffold(body: buildWidget);
    } else {
      return buildWidget;
    }
  }
}
