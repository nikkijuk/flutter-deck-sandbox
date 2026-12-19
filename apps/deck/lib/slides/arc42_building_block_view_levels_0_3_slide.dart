import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

class Arc42BuildingBlockViewLevels03Slide extends FlutterDeckSlideWidget {
  const Arc42BuildingBlockViewLevels03Slide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/arc42-building-block-view-levels-0-3',
          title: 'Arc42: Building block view: Levels 0-3',
          header: FlutterDeckHeaderConfiguration(
            title: 'Arc42: Building block view: Levels 0-3',
          ),
          preloadImages: {'assets/bb_hierarchy.png'},
        ),
      );

  @override
  FlutterDeckSlide build(BuildContext context) {
    return FlutterDeckSlide.split(
      leftBuilder: (context) => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: [
          Text(
            '"The building block view shows the static decomposition of the system into building blocks (modules, components, subsystems, classes, interfaces, packages, libraries, frameworks, layers, partitions, tiers, functions, macros, operations, data structures, …) as well as their dependencies (relationships, associations, …)"',
            style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
          ),
          Text(
            '- arc42.org',
            style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
      rightBuilder: (context) => Center(
        child: Image.asset(
          'assets/bb_hierarchy.png',
          semanticLabel: 'bb overview',
        ),
      ),
    );
  }
}
