import 'package:hive/hive.dart';
import 'location_info.dart';
part 'character.g.dart';

@HiveType(typeId: 2)
class Character {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final String status;
  @HiveField(3)
  final String species;
  @HiveField(4)
  final String image;
  @HiveField(5)
  final LocationInfo location;

  const Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.image,
    required this.location,
  });

  factory Character.fromJson(Map<String, dynamic> json) => Character(
    id: json['id'] as int,
    name: json['name'] ?? '',
    status: json['status'] ?? 'unknown',
    species: json['species'] ?? '',
    image: json['image'] ?? '',
    location: LocationInfo.fromJson(json['location'] ?? const {}),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'status': status,
    'species': species,
    'image': image,
    'location': location.toJson(),
  };
}
