import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

class BuildingBetterDecksSlide extends FlutterDeckSlideWidget {
  const BuildingBetterDecksSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/building-better-decks',
          title: 'Building Better Decks',
        ),
      );

  @override
  FlutterDeckSlide build(BuildContext context) {
    return FlutterDeckSlide.title(
      title: 'Building Better Decks',
      subtitle: 'Slides as code, with flutter_deck',
    );
  }
}
