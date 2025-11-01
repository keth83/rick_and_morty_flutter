import 'package:hive/hive.dart';
part 'location_info.g.dart';

@HiveType(typeId: 1)
class LocationInfo {
  @HiveField(0)
  final String name;
  @HiveField(1)
  final String url;

  const LocationInfo({required this.name, required this.url});

  factory LocationInfo.fromJson(Map<String, dynamic> json) =>
      LocationInfo(name: json['name'] ?? '', url: json['url'] ?? '');

  Map<String, dynamic> toJson() => {'name': name, 'url': url};
}
