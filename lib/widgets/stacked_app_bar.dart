import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class StackedAppBar extends StatelessWidget {
  final String image;
  final String topTitle;
  final String bottomTitle;
  final Widget? leading;
  final double height;

  const StackedAppBar({
    super.key,
    required this.image,
    required this.topTitle,
    required this.bottomTitle,
    this.leading,
    this.height = 140,
  });

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.bodyLarge;

    return SizedBox(
      height: height,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [

            Image.asset(image, fit: BoxFit.cover),


            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, AppColors.black],
                ),
              ),
            ),

            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(topTitle, style: titleStyle),
              ),
            ),

            Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding:  EdgeInsets.all(12),
                child: Text(bottomTitle, style: titleStyle),
              ),
            ),
            
            if (leading != null) Positioned(left: 8, top: 8, child: leading!),
          ],
        ),
      ),
    );
  }
}