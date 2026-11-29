import 'package:flutter/material.dart';
import '../core/app_assets.dart';
import '../data/planets_data.dart';
import '../widgets/planet_page_item.dart';
import '../widgets/planet_switcher_bar.dart';
import '../widgets/red_action_button.dart';
import '../widgets/stacked_app_bar.dart';
import 'planet_details_screen.dart';
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final PageController controller = PageController(viewportFraction: 0.7);
  int index = 0;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void previous() => controller.previousPage(
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  );

  void next() => controller.nextPage(
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  );

  @override
  Widget build(BuildContext context) {
    final planet = planets[index];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 16),

              const StackedAppBar(
                image: AppAssets.appBarBackground,
                topTitle: 'Explore',
                bottomTitle: 'Which planet\nwould you like to explore?',
              ),


              Expanded(
                child: PageView.builder(
                  controller: controller,
                  itemCount: planets.length,
                  onPageChanged: (i) => setState(() => index = i),
                  itemBuilder: (_, i) => PlanetPageItem(
                    planet: planets[i],
                    isSelect: i == index,
                  ),
                ),
              ),


              PlanetSwitcherBar(
                planetName: planet.name,
                onPrevious: previous,
                onNext: next,
              ),

              const SizedBox(height: 16),

              RedActionButton(
                title: 'Explore ${planet.name}',
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PlanetDetailsScreen(planet: planet),
                  ),
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}