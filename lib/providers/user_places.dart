import 'package:flutter_riverpod/legacy.dart';
import 'package:fav_place/modals/place.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart' as syspath;
import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart' as sql;
import 'package:sqflite/sqlite_api.dart';
import 'package:location/location.dart';

Future<Database> _getDatabase() async {
    final dbPath = await sql.getDatabasesPath();
    final db = await sql.openDatabase(
      path.join(dbPath, 'places.db'),
      onCreate: (db, version) {
        return db.execute(
          'create table user_places(id text primary key,title text,image text,lat real,lang real)',
        );
      },
      version: 1,
    );
    return db;
  }
class UserPlaceNotifier extends StateNotifier<List<Place>> {
  UserPlaceNotifier() : super([]) {
  loadPlaces();
}

  

  Future<void> loadPlaces() async{
    final db = await _getDatabase();
    final data =await db.query('user_places');
    final places = data.map((row)=> Place(
      id: row['id'] as String,
      title: row['title'] as String,
      image: File(row['image'] as String),
      location: LocationData.fromMap({
        'latitude':row['lat'],
        'longitude':row['lang'],
      }),
    )).toList();
    state = places;
  }
  Future<void> addPlace(String title, File image, LocationData location) async {
    final appDir = syspath.getApplicationDocumentsDirectory();
    final fileName = path.basename(image.path);
    final copiedImage = await image.copy('${(await appDir).path}/$fileName');
    final newPlace = Place(
      title: title,
      image: copiedImage,
      location: location,
    );
    final db = await _getDatabase();
    await db.insert('user_places',{
      'id':newPlace.id,
      'title':newPlace.title,
      'image':newPlace.image.path,
      'lat':newPlace.location.latitude,
      'lang':newPlace.location.longitude,
    });
    state = [...state, newPlace];
  }
}

final userPlacesProvider =
    StateNotifierProvider<UserPlaceNotifier, List<Place>>(
      (ref) => UserPlaceNotifier(),
    );
