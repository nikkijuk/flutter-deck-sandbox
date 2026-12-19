import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

class Arc42BuildingBlockViewLevel2Slide extends FlutterDeckSlideWidget {
  const Arc42BuildingBlockViewLevel2Slide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/arc42-building-block-view-level-2',
          title: 'Arc42: Building block view: Level 2',
          header: FlutterDeckHeaderConfiguration(
            title: 'Arc42: Building block view: Level 2',
          ),
          preloadImages: {'assets/bb_level_2.png'},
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
            'Level 2 describes the subsystems components internal structure and behavior.',
            style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
          ),
          Text(
            'Components and connections define possible interactions of modules.',
            style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
          ),
          Text(
            'Examples: Products listing feature, Products repository, Credit rating service, etc.',
            style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
          ),
          Text(
            'Level 2 modules A1, A2, A3 and B1, B2 are refined in level 3 if required.',
            style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
      rightBuilder: (context) => Center(
        child: Image.asset(
          'assets/bb_level_2.png',
          semanticLabel: 'bb level 2',
        ),
      ),
    );
  }
}
