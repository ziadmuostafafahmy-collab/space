import '../core/app_assets.dart';

class Planet {
  final String name;
  final String fileName;
  final String title;
  final String about;
  final String distanceFromSun;
  final String lengthOfDay;
  final String orbitalPeriod;
  final String radius;
  final String mass;
  final String gravity;
  final String surfaceArea;

  const Planet({
    required this.name,
    required this.fileName,
    required this.title,
    required this.about,
    required this.distanceFromSun,
    required this.lengthOfDay,
    required this.orbitalPeriod,
    required this.radius,
    required this.mass,
    required this.gravity,
    required this.surfaceArea,
  });


  factory Planet.fromMap(Map<String, String> map) {
    return Planet(
      name: map['name']!,
      fileName: map['name']!.toLowerCase(),
      title: map['title']!,
      about: map['about']!,
      distanceFromSun: map['distanceFromSun']!,
      lengthOfDay: map['lengthOfDay']!,
      orbitalPeriod: map['orbitalPeriod']!,
      radius: map['radius']!,
      mass: map['mass']!,
      gravity: map['gravity']!,
      surfaceArea: map['surfaceArea']!,
    );
  }


  String get imagePath => AppAssets.planetImage(fileName);
  String get modelPath => AppAssets.planetModel(fileName);
}