import 'package:deck/palette.dart';
import 'package:deck/slides/app_architecture_slide.dart';
import 'package:deck/slides/arc42_directory_slides.dart';
import 'package:deck/slides/arc42_sdd_code_sync.dart';
import 'package:deck/slides/code_checks_slides.dart';
import 'package:deck/slides/code_health_slide.dart';
import 'package:deck/slides/code_review_slide.dart';
import 'package:deck/slides/dart_lints_slide.dart';
import 'package:deck/slides/dart_modules_slide.dart';
import 'package:deck/slides/dart_tests_slide.dart';
import 'package:deck/slides/modulith_slides.dart';
import 'package:deck/slides/monolith_slides.dart';
import 'package:deck/slides/openspec_slides.dart';
import 'package:deck/slides/process_todos_slide.dart';
import 'package:deck/slides/software_architecture_slide.dart';
import 'package:deck/slides/token_cost_slide.dart';
import 'package:flutter/services.dart';
import 'package:flutter_deck/flutter_deck.dart';
import 'package:flutter_deck_client/flutter_deck_client.dart';
import 'package:flutter_deck_web_client/flutter_deck_web_client.dart';
import 'package:material_ui/material_ui.dart';

import 'slides/slides.dart';

void main() => runApp(DeckApp(client: FlutterDeckWebClient()));

class DeckApp extends StatelessWidget {
  const DeckApp({this.client, super.key});

  /// Synchronisiert die Präsentation mit der Presenter View.
  final FlutterDeckClient? client;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterDeckThemeData.fromTheme(
      ThemeData(
        fontFamily: 'Inter',
        scaffoldBackgroundColor: Palette.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Palette.accent,
          brightness: Brightness.dark,
        ).copyWith(surface: Palette.background, onSurface: Palette.text),
      ),
    );

    return FlutterDeckApp(
      themeMode: ThemeMode.dark,
      darkTheme: theme,
      lightTheme: theme,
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
      speakerInfo: const FlutterDeckSpeakerInfo(
        name: 'Niklas & Jukka',
        description: 'Flutter enthusiasts',
        imagePath: 'assets/generalist_programmer.png',
        socialHandle: '',
      ),
      slides: [
        const TitleSlide(),
        const SoftwareEntropySlide(),
        const CodeReviewSlide(),
        const CodeHealthSlide(),
        const TokenCostSlide(),
        const SoftwareArchitectureSlide(),
        const Arc42SddCodeSlide(),
        ...processTodoSlides(),
        const AppArchitectureSlide(),
        ...monolithSlides(),
        ...modulithSlides(),
        ...dartModulesSlides(),
        ...codeChecksSlides(),
        ...dartTestsSlides(),
        ...dartLintsSlides(),
        ...openspecSlides(),
        ...arc42Slides(),
        const Arc42BuildingBlockViewLevels03Slide(),
        const Arc42BuildingBlockViewLevel0Slide(),
        const Arc42BuildingBlockViewLevel1Slide(),
        const Arc42BuildingBlockViewLevel2Slide(),
        const Arc42BuildingBlockViewLevel3Slide(),
        const WhySlidesAsCodeSlide(),
        const Slide100(),
        const InTheirWordsSlide(),
        const ShowMeTheCodeSlide(),
        const ThanksSlide(),
      ],
    );
  }
}
