import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

class Arc42BuildingBlockViewLevel3Slide extends FlutterDeckSlideWidget {
  const Arc42BuildingBlockViewLevel3Slide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/arc42-building-block-view-level-3',
          title: 'Arc42: Building block view: Level 3',
          header: FlutterDeckHeaderConfiguration(
            title: 'Arc42: Building block view: Level 3',
          ),
          preloadImages: {'assets/bb_level_3.png'},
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
            'Level 3 describes the components interfaces, implementation logic, models and data structures.',
            style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
          ),
          Text(
            'In real world level 3 is hardly ever used, except for risky and complex parts of system.',
            style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
          ),
          Text(
            'AI and spec driven development might require defining level 3 to limit architecture drift.',
            style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
          ),
          Text(
            'Example: Internal implementation of Lakos.',
            style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
          ),
          Text(
            'Lakos is generator, which creates static structure descriptions from import definitions.',
            style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
          ),
          Text(
            'https://pub.dev/packages/lakos',
            style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
      rightBuilder: (context) => Center(
        child: Image.asset(
          'assets/bb_level_3.png',
          semanticLabel: 'bb level 3',
        ),
      ),
    );
  }
}
