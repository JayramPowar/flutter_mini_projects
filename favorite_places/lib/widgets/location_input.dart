import 'package:favorite_places/models/place.dart';
import 'package:flutter/material.dart';

class LocationInput extends StatefulWidget {
  const LocationInput({super.key, required this.onSelectLocation});

  final void Function(PlaceLocation location) onSelectLocation;

  @override
  State<LocationInput> createState() => _LocationInputState();
}

class _LocationInputState extends State<LocationInput> {
  PlaceLocation? _selectedLocation;
  var _isGettingLocation = false;

  String get locationImage {
    if (_selectedLocation == null) return '';

    final lat = _selectedLocation!.latitude;
    final lng = _selectedLocation!.longitude;
    // Static placeholder image from picsum.photos
    return 'https://picsum.photos/600/300?random=$lat$lng';
  }

  void _getCurrentLocation() async {
    setState(() {
      _isGettingLocation = true;
    });

    // Simulate getting location with mock data
    await Future.delayed(const Duration(seconds: 1));

    // Generate random-ish coordinates
    final randomSeed = DateTime.now().millisecondsSinceEpoch;
    final lat = 18.5204 + (randomSeed % 100) / 1000; // Pune area coordinates
    final lng = 73.8567 + (randomSeed % 100) / 1000;

    // Mock address
    final addresses = [
      'Koregaon Park, Pune, Maharashtra, India',
      'Shivaji Nagar, Pune, Maharashtra, India',
      'Viman Nagar, Pune, Maharashtra, India',
      'Hadapsar, Pune, Maharashtra, India',
      'Kothrud, Pune, Maharashtra, India',
      'Baner, Pune, Maharashtra, India',
      'Wakad, Pune, Maharashtra, India',
      'Hinjewadi, Pune, Maharashtra, India',
    ];

    final randomAddress = addresses[randomSeed % addresses.length];

    setState(() {
      _selectedLocation = PlaceLocation(
        latitude: lat,
        longitude: lng,
        address: randomAddress,
      );
      _isGettingLocation = false;
    });

    widget.onSelectLocation(_selectedLocation!);
  }

  @override
  Widget build(BuildContext context) {
    Widget prevContent = Text(
      'No location chosen',
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );

    if (_selectedLocation != null) {
      prevContent = Image.network(
        locationImage,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.grey[300],
            child: const Icon(Icons.map, size: 50, color: Colors.grey),
          );
        },
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return const Center(child: CircularProgressIndicator());
        },
      );
    }

    if (_isGettingLocation) {
      prevContent = const CircularProgressIndicator();
    }

    return Column(
      children: [
        Container(
          alignment: Alignment.center,
          height: 170,
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(
              width: 1,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          child: prevContent,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextButton.icon(
              icon: const Icon(Icons.location_on),
              label: const Text("Get location"),
              onPressed: _getCurrentLocation,
            ),
            TextButton.icon(
              icon: const Icon(Icons.map),
              label: const Text("Select on Maps"),
              onPressed: () {},
            ),
          ],
        ),
      ],
    );
  }
}
