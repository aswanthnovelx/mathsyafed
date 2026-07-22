import 'dart:async';
import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

class LiveTrackingScreen extends StatefulWidget {
  const LiveTrackingScreen({super.key});

  @override
  State<LiveTrackingScreen> createState() => _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen> {
  static const _fallbackDestination = LatLng(13.0418, 80.2341);
  static const _fallbackRider = LatLng(13.0471, 80.2408);
  static const _fallbackRestaurant = LatLng(13.0525, 80.2498);

  final Completer<GoogleMapController> _controller = Completer();
  LatLng _destination = _fallbackDestination;
  LatLng _rider = _fallbackRider;
  LatLng _restaurant = _fallbackRestaurant;
  bool _locating = true;
  String? _locationMessage;

  List<LatLng> get _route => [
    _restaurant,
    _between(_restaurant, _rider, .35),
    _between(_restaurant, _rider, .7),
    _rider,
    _between(_rider, _destination, .55),
    _destination,
  ];

  LatLng _between(LatLng start, LatLng end, double amount) => LatLng(
    start.latitude + (end.latitude - start.latitude) * amount,
    start.longitude + (end.longitude - start.longitude) * amount,
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _useDeviceLocation());
  }

  Future<void> _useDeviceLocation() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        if (mounted) {
          setState(() {
            _locating = false;
            _locationMessage = 'Location is off — showing delivery area';
          });
        }
        return;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        if (mounted) {
          setState(() {
            _locating = false;
            _locationMessage = 'Allow location for precise tracking';
          });
        }
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 10),
        ),
      );
      final destination = LatLng(position.latitude, position.longitude);
      final rider = LatLng(position.latitude + .003, position.longitude + .002);
      final restaurant = LatLng(
        position.latitude + .008,
        position.longitude + .007,
      );

      if (!mounted) return;
      setState(() {
        _destination = destination;
        _rider = rider;
        _restaurant = restaurant;
        _locating = false;
        _locationMessage = 'Using your precise location';
      });

      final GoogleMapController controller = await _controller.future;
      controller.animateCamera(CameraUpdate.newCameraPosition(
        CameraPosition(target: destination, zoom: 15.5),
      ));
    } catch (_) {
      if (mounted) {
        setState(() {
          _locating = false;
          _locationMessage = 'Showing the latest delivery location';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommonAppBar(
        title: 'Live Tracking',
        onBack: () => Navigator.of(context).pop(),
      ),
      body: Stack(
        children: [
          GoogleMap(
            key: const Key('liveDeliveryMap'),
            mapType: MapType.normal,
            initialCameraPosition: const CameraPosition(
              target: _fallbackRider,
              zoom: 14.2,
            ),
            onMapCreated: (GoogleMapController controller) {
              if (!_controller.isCompleted) {
                _controller.complete(controller);
              }
            },
            polylines: {
              Polyline(
                polylineId: const PolylineId('route'),
                points: _route,
                width: 4,
                color: AppColors.secondary,
              ),
            },
            markers: {
              Marker(
                markerId: const MarkerId('restaurant'),
                position: _restaurant,
                infoWindow: const InfoWindow(title: 'ORDER PICKED'),
                icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
              ),
              Marker(
                markerId: const MarkerId('rider'),
                position: _rider,
                infoWindow: const InfoWindow(title: 'TRACKING #3642'),
                icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
              ),
              Marker(
                markerId: const MarkerId('destination'),
                position: _destination,
                infoWindow: const InfoWindow(title: 'YOUR LOCATION'),
                icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
              ),
            },
          ),
          Positioned(
            top: 12,
            left: 12,
            right: 12,
            child: IgnorePointer(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Container(
                  key: ValueKey(_locating),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .94),
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: .08),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_locating)
                        const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: AppColors.secondary,
                          ),
                        )
                      else
                        const Icon(
                          Icons.gps_fixed_rounded,
                          size: 18,
                          color: AppColors.secondary,
                        ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          _locating
                              ? 'Getting accurate location…'
                              : _locationMessage ?? 'Live order tracking',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextHelper.textbutton.copyWith(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const _RiderDetailsCard(),
        ],
      ),
    );
  }
}

class _RiderDetailsCard extends StatelessWidget {
  const _RiderDetailsCard();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 32,
      left: 24,
      right: 24,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 24,
                  backgroundColor: AppColors.background,
                  child: Icon(
                    Icons.person,
                    color: AppColors.textsecondary,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Rakesh Kumar',
                        style: TextHelper.heading3.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              size: 14,
                              color: Color(0xFFFFB01D),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '4.8',
                              style: TextHelper.textbutton.copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '(124 deliveries)',
                              style: TextHelper.textbutton.copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.textsecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.call_rounded,
                      size: 22,
                      color: AppColors.secondary,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Divider(
                height: 1,
                color: AppColors.secondary.withValues(alpha: .15),
              ),
            ),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Icon(
                    Icons.two_wheeler_rounded,
                    size: 18,
                    color: AppColors.textsecondary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Honda Activa • KL 01 AB 1234',
                    style: TextHelper.textbutton.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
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
}
