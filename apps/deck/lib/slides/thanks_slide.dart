import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

class ThanksSlide extends FlutterDeckSlideWidget {
  const ThanksSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/thanks',
        ),
      );

  @override
  FlutterDeckSlide build(BuildContext context) {
    return FlutterDeckSlide.title(
      title: 'Thanks!',
      subtitle: 'Questions?',
    );
  }
}
