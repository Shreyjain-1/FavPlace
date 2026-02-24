import 'package:fav_place/screens/place_detail.dart';
import 'package:flutter/material.dart';
import 'package:fav_place/modals/place.dart';

class PlaceListWidget extends StatelessWidget {
  final List<Place> places;
  const PlaceListWidget({super.key, required this.places});
  @override
  Widget build(BuildContext context) {
    if (places.isEmpty){
      return Center(
        child: Text(
          "No places added yet!",
          style: Theme.of(context).textTheme.titleMedium!.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      );
    }
    return ListView.builder(
      itemCount: places.length,
      itemBuilder: (ctx, index) => ListTile(
        onTap: (){
          Navigator.of(context).push(MaterialPageRoute(builder:(context) =>PlaceDetailScreen(placeId: places[index].id) ));
        },
        leading: CircleAvatar(
          radius: 26,
          backgroundImage: FileImage(places[index].image),
        ),
        title: Text(
          places[index].title,
          style: Theme.of(context).textTheme.titleMedium!.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}
