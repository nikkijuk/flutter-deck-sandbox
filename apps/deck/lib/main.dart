import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_deck/flutter_deck.dart';

import 'slides/slides.dart';

void main() => runApp(const DeckApp());

class DeckApp extends StatelessWidget {
  const DeckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FlutterDeckApp(
      configuration: FlutterDeckConfiguration(
        background: const FlutterDeckBackgroundConfiguration(
          light: FlutterDeckBackground.solid(Color(0xFFB5FFFC)),
          dark: FlutterDeckBackground.solid(Color(0xFF16222A)),
        ),
        controls: const FlutterDeckControlsConfiguration(
          presenterToolbarVisible: true,
          gestures: FlutterDeckGesturesConfiguration.mobileOnly(),
          shortcuts: FlutterDeckShortcutsConfiguration(
            enabled: true,
            nextSlide: const {SingleActivator(LogicalKeyboardKey.arrowRight)},
            previousSlide: const {
              SingleActivator(LogicalKeyboardKey.arrowLeft),
            },
            toggleMarker: const {
              SingleActivator(
                LogicalKeyboardKey.keyM,
                control: true,
                meta: true,
              ),
            },
            toggleNavigationDrawer: const {
              SingleActivator(
                LogicalKeyboardKey.period,
                control: true,
                meta: true,
              ),
            },
          ),
        ),
        footer: const FlutterDeckFooterConfiguration(
          showSlideNumbers: true,
          widget: FlutterLogo(),
        ),
        header: const FlutterDeckHeaderConfiguration(showHeader: false),
        marker: const FlutterDeckMarkerConfiguration(
          color: Colors.cyan,
          strokeWidth: 8.0,
        ),
        progressIndicator: const FlutterDeckProgressIndicator.gradient(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.pink, Colors.purple],
          ),
          backgroundColor: Colors.black,
        ),
        slideSize: FlutterDeckSlideSize.fromAspectRatio(
          aspectRatio: const FlutterDeckAspectRatio.ratio16x10(),
          resolution: const FlutterDeckResolution.fromWidth(1440),
        ),
        transition: const FlutterDeckTransition.fade(),
      ),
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
        GenieSlide(),
        Arc42BuildingBlockViewLevels03Slide(),
        Arc42BuildingBlockViewLevel0Slide(),
        Arc42BuildingBlockViewLevel1Slide(),
        Arc42BuildingBlockViewLevel2Slide(),
        Arc42BuildingBlockViewLevel3Slide(),
        WhySlidesAsCodeSlide(),
        Slide100(),
        InTheirWordsSlide(),
        ShowMeTheCodeSlide(),
        ThanksSlide(),
      ],
    );
  }
}
