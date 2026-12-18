import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

import 'slides/slides.dart';

void main() => runApp(const DeckApp());

class DeckApp extends StatelessWidget {
  const DeckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FlutterDeckApp(
      configuration: const FlutterDeckConfiguration(),
      slides: const [
        BuildingBetterDecksSlide(),
        WhySlidesAsCodeSlide(),
        Slide100(),
        InTheirWordsSlide(),
        ShowMeTheCodeSlide(),
        ThanksSlide(),
      ],
    );
  }
}
