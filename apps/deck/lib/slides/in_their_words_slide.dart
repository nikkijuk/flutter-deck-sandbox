import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

class InTheirWordsSlide extends FlutterDeckSlideWidget {
  const InTheirWordsSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/in-their-words',
          title: 'In their words',
        ),
      );

  @override
  FlutterDeckSlide build(BuildContext context) {
    return FlutterDeckSlide.quote(
      quote: 'The best presentation tool is the one you never fight.',
      attribution: '— A tired conference speaker',
    );
  }
}
