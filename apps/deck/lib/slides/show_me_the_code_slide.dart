import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

class ShowMeTheCodeSlide extends FlutterDeckSlideWidget {
  const ShowMeTheCodeSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/show-me-the-code',
          title: 'Show me the code',
          header: FlutterDeckHeaderConfiguration(title: 'Show me the code'),
        ),
      );

  @override
  FlutterDeckSlide build(BuildContext context) {
    return FlutterDeckSlide.blank(
      builder: (context) => const Center(
        child: FlutterDeckCodeHighlight(
          code: '''
FlutterDeckApp(
  slides: [const TitleSlide()],
);''',
        ),
      ),
    );
  }
}
