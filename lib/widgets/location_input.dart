import 'package:flutter/material.dart';
import 'package:location/location.dart';

class LocationInput extends StatefulWidget {
  final void Function(LocationData location) onSelectedLocation;
  const LocationInput({super.key, required this.onSelectedLocation});

  @override
  State<LocationInput> createState() {
    return _LocationInputState();
  }
}

class _LocationInputState extends State<LocationInput> {
  LocationData? _location;
  bool isGettingLocation = false;

  Future<void> _currentLocation() async {
    setState(() {
      isGettingLocation = true;
    });

    Location location = Location();

    bool serviceEnabled;
    PermissionStatus permissionGranted;
    LocationData locationData;

    serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) {
        return;
      }
    }

    permissionGranted = await location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        return;
      }
    }

    locationData = await location.getLocation();

    setState(() {
      _location = locationData;
      isGettingLocation = false;
    });
    widget.onSelectedLocation(locationData);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 170,
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(
              width: 1,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          child: isGettingLocation
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : _location == null
                  ? Center(
                      child: Text(
                        'No location chosen',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    )
                  : Center(
                    child: Text(
                        'Lat: ${_location!.latitude}, Lng: ${_location!.longitude}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                  ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextButton.icon(
              onPressed: _currentLocation,
              label: const Text("Current Location"),
              icon: const Icon(Icons.my_location),
            ),
            TextButton.icon(
              onPressed: () {},
              label: const Text("Select Location"),
              icon: const Icon(Icons.location_on),
            ),
          ],
        ),
      ],
    );
  }
}
