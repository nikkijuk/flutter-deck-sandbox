import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

class Arc42BuildingBlockViewLevel1Slide extends FlutterDeckSlideWidget {
  const Arc42BuildingBlockViewLevel1Slide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/arc42-building-block-view-level-1',
          title: 'Arc42: Building block view: Level 1',
          header: FlutterDeckHeaderConfiguration(
            title: 'Arc42: Building block view: Level 1',
          ),
          preloadImages: {'assets/bb_level_1.png'},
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
            'Level 1 describes the system\'s main components and general structure of system.',
            style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
          ),
          Text(
            'Subsystems are described and can be broken down to components in lower levels.',
            style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
          ),
          Text(
            'Examples: Administrative app, eCommerce app, Product catalog backend, Shipping batch processing, etc.',
            style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
          ),
          Text(
            'Level 1 subsystems A and B are refined in level 3.',
            style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
      rightBuilder: (context) => Center(
        child: Image.asset(
          'assets/bb_level_1.png',
          semanticLabel: 'bb level 1',
        ),
      ),
    );
  }
}
