import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

class Slide100 extends FlutterDeckSlideWidget {
  const Slide100()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/100',
          title: '100%',
        ),
      );

  @override
  FlutterDeckSlide build(BuildContext context) {
    return FlutterDeckSlide.bigFact(
      title: '100%',
      subtitle: 'Flutter, all the way down',
    );
  }
}
