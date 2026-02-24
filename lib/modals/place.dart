import 'package:location/location.dart';
import 'package:uuid/uuid.dart';
import 'dart:io';

final uuid = Uuid();

class Place {
  Place({required this.title, required this.image, required this.location,String? id})
    : id = id ?? uuid.v4();
  final String title;
  final String id;
  final File image;
  final LocationData location;
}
