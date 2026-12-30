import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

class TitlieSlide extends FlutterDeckSlideWidget {
  const TitlieSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/architecturally-guided-sdd',
          title: 'Architecturally Guided Spec Driven Development',
        ),
      );

  @override
  FlutterDeckSlide build(BuildContext context) {
    return FlutterDeckSlide.title(
      title: 'Architecturally Guided Spec Driven Development',
      subtitle: 'arc42, sdd and modular app architecture',
    );
  }
}
