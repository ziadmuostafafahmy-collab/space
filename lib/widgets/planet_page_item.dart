import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import '../models/planet.dart';

class PlanetPageItem extends StatefulWidget {
  final Planet planet;
  final bool isSelect;

  const PlanetPageItem({
    super.key,
    required this.planet,
    required this.isSelect,
  });

  @override
  State<PlanetPageItem> createState() => _PlanetPageItemState();
}

class _PlanetPageItemState extends State<PlanetPageItem> {
  final Flutter3DController controller = Flutter3DController();
  bool loaded = false;

  @override
  void didUpdateWidget(covariant PlanetPageItem oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.isSelect != widget.isSelect) {
      loaded = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final image = Image.asset(widget.planet.imagePath, fit: BoxFit.contain);

    return Padding(
      padding: const EdgeInsets.all(8),
      child: !widget.isSelect
          ? image
          : Stack(
        fit: StackFit.expand,
        children: [

          if (!loaded) image,


          Opacity(
            opacity: loaded ? 1 : 0,
            child: IgnorePointer(
              child: Flutter3DViewer(
                key: ValueKey(widget.planet.fileName),
                controller: controller,
                src: widget.planet.modelPath,
                onLoad: (_) {
                  controller.startRotation(rotationSpeed: 30);
                  if (mounted) setState(() => loaded = true);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}