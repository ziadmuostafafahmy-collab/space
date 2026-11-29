import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import '../core/app_assets.dart';
import '../widgets/circle_arrow_button.dart';
import '../models/planet.dart';
import '../widgets/planet_info_row.dart';
import '../widgets/stacked_app_bar.dart';

class PlanetDetailsScreen extends StatelessWidget {
  final Planet planet;

  const PlanetDetailsScreen({super.key, required this.planet});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              StackedAppBar(
                image: AppAssets.appBarBackground,
                topTitle: planet.name,
                bottomTitle: planet.title,
                leading: CircleArrowButton(
                  icon: Icons.arrow_back,
                  onPressed: () => Navigator.pop(context),
                ),
              ),


              SizedBox(
                height: 280,
                child: Flutter3DViewer(src: planet.modelPath),
              ),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('About', style: textTheme.titleLarge ),
                      const SizedBox(height: 8),
                      Text(planet.about, style: textTheme.bodyLarge),
                      const SizedBox(height: 16),
                      PlanetInfoRow(
                          label: 'Distance from Sun (km)',
                          value: planet.distanceFromSun),
                      PlanetInfoRow(
                          label: 'Length of Day (hours)',
                          value: planet.lengthOfDay),
                      PlanetInfoRow(
                          label: 'Orbital Period (Earth years)',
                          value: planet.orbitalPeriod),
                      PlanetInfoRow(label: 'Radius (km)', value: planet.radius),
                      PlanetInfoRow(label: 'Mass (kg)', value: planet.mass),
                      PlanetInfoRow(
                          label: 'Gravity (m/s²)', value: planet.gravity),
                      PlanetInfoRow(
                          label: 'Surface Area (km²)',
                          value: planet.surfaceArea),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}