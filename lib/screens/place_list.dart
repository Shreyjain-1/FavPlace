import 'package:fav_place/providers/user_places.dart';
import 'package:flutter/material.dart';
import 'package:fav_place/widgets/place_list_widget.dart';
import 'package:fav_place/screens/add_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PlaceListScreen extends ConsumerStatefulWidget {
  const PlaceListScreen({super.key});

  @override
  ConsumerState<PlaceListScreen> createState() => _PlaceListScreenState();
}

class _PlaceListScreenState extends ConsumerState<PlaceListScreen> {
  late Future<void> _placesFuture;
  
  @override
  void initState() {
    super.initState();
    _placesFuture = ref.read(userPlacesProvider.notifier).loadPlaces();
  }

  @override
  Widget build(BuildContext context) {
    final userPlaces = ref.watch(userPlacesProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("Fav Places"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddPlaceScreen()),
              );
            },
            icon: const Icon(Icons.add),
            color: Theme.of(context).colorScheme.onPrimaryContainer,
          ),
        ],
      ),
      body: FutureBuilder<void>(
        future: _placesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text("Loading your places..."),
                ],
              ),
            );
          }
          
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  Text("Error loading places: ${snapshot.error}"),
                ],
              ),
            );
          }
          
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: PlaceListWidget(places: userPlaces),
          );
        },
      ),
    );
  }
}
