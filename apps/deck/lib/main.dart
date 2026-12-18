import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

import 'slides/slides.dart';

void main() => runApp(const DeckApp());

class DeckApp extends StatelessWidget {
  const DeckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FlutterDeckApp(
      lightTheme: FlutterDeckThemeData.light(),
      darkTheme: FlutterDeckThemeData.dark(),
      themeMode: ThemeMode.system,
      speakerInfo: const FlutterDeckSpeakerInfo(
        name: 'Niklas & Jukka',
        description: 'Flutter enthusiasts',
        imagePath: 'assets/generalist_programmer.png',
        socialHandle: '',
      ),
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
