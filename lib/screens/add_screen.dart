import 'package:fav_place/widgets/image_input.dart';
import 'package:fav_place/widgets/location_input.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fav_place/providers/user_places.dart';
import 'package:location/location.dart';

class AddPlaceScreen extends ConsumerStatefulWidget {
  const AddPlaceScreen({super.key});


  @override
  ConsumerState<AddPlaceScreen> createState() => _AddPlaceScreenState();
}

class _AddPlaceScreenState extends ConsumerState<AddPlaceScreen> {
  final _titleController = TextEditingController();
  File? _selectedImage;
  LocationData? _selectedLocation;
  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }
  void _savePlace() async {
    final enteredtitle = _titleController.text;

    if (enteredtitle.isEmpty || _selectedImage == null || _selectedLocation == null) {
      showAboutDialog(
        context: context,
        children: const [
          Text(
            "Please enter a title, select an image, and set a location!",
            style: TextStyle(color: Colors.red),
          ),
        ],
      );
      return;
    }

    await ref
        .read(userPlacesProvider.notifier)
        .addPlace(enteredtitle, _selectedImage!,_selectedLocation!);

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add a New Place")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              decoration: const InputDecoration(labelText: "Title"),
              style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
              controller: _titleController,
            ),
            const SizedBox(height: 16),

            ImageInput(
              onSelectedImage: (image) {
                _selectedImage = image;
              },
            ),
            const SizedBox(height: 16),

            LocationInput(
              onSelectedLocation: (location){
                _selectedLocation=location;
              },
            ),
            const SizedBox(height: 24),

            ElevatedButton.icon(
              onPressed: _savePlace,
              label: const Text("Add Place"),
              icon: const Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}