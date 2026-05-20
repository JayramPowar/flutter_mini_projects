import 'package:favorite_places/models/place.dart';
import 'package:favorite_places/screens/places_details.dart';
import 'package:flutter/material.dart';

class PlacesList extends StatelessWidget {
  const PlacesList({super.key, required this.places});

  final List<Place> places;

  @override
  Widget build(BuildContext context) {
    if (places.isEmpty) {
      return const Center(
        child: Text(
          'No places added yet, start adding some!',
          style: TextStyle(fontSize: 24, color: Colors.white70),
        ),
      );
    }

    return ListView.builder(
      itemCount: places.length,
      itemBuilder: (context, index) {
        final place = places[index];
        return ListTile(
          
          leading: CircleAvatar(
            radius: 24,
            backgroundImage: FileImage(place.image),),
          title: Text(
            place.title,
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          subtitle: Text(place.location.address,style: Theme.of(context).textTheme.bodySmall!.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (ctx) => PlacesDetails(place: place)),
            );
          },
        );
      },
    );
  }
}
