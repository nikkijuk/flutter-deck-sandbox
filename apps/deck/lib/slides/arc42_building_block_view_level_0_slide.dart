import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

class Arc42BuildingBlockViewLevel0Slide extends FlutterDeckSlideWidget {
  const Arc42BuildingBlockViewLevel0Slide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/arc42-building-block-view-level-0',
          title: 'Arc42: Building block view: Level 0',
          header: FlutterDeckHeaderConfiguration(
            title: 'Arc42: Building block view: Level 0',
          ),
          preloadImages: {'assets/bb_level_0.png'},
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
            'Level 0 describes overall context where system is used.',
            style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
          ),
          Text(
            'Integrations to other systems, clients and users of system put the system in scope.',
            style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
      rightBuilder: (context) => Center(
        child: Image.asset(
          'assets/bb_level_0.png',
          semanticLabel: 'bb level 0',
        ),
      ),
    );
  }
}
