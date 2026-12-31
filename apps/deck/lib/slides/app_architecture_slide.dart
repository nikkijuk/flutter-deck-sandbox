import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

class AppArchitectureSlide extends FlutterDeckSlideWidget {
  const AppArchitectureSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/app-architecture',
          title: 'App Architecture',
          header: FlutterDeckHeaderConfiguration(title: 'App Architecture'),
          preloadImages: {'assets/feature-architecture-simplified.png'},
        ),
      );

  @override
  FlutterDeckSlide build(BuildContext context) {
    return FlutterDeckSlide.split(
      leftBuilder: (context) => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: [
          for (final quote in const [
            '"Separation-of-concerns is the most important principle to follow when designing your Flutter app. Your Flutter application should split into two broad layers, the UI layer and the Data layer."',
            '"Each layer is further split into different components, each of which has distinct responsibilities, a well-defined interface, boundaries and dependencies."',
            '- docs.flutter.dev | Guide to app architecture.',
          ])
            Text(
              quote,
              style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
            ),
        ],
      ),
      rightBuilder: (context) => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: [
          Image.asset(
            'assets/feature-architecture-simplified.png',
            semanticLabel: 'features and futures',
          ),
          for (final quote in const [
            'LLMs consistently perform better in healthy code.',
            'Unhealthy code triggered a higher rate of AI-introduced defects across the board.',
            'Average CodeHealth is at 5.15 in the Industrial & Technology sector.',
          ])
            Text(
              quote,
              style: FlutterDeckTheme.of(context).textTheme.bodyMedium,
            ),
          /*
          Image.asset(
            'assets/laws_evolution.png',
            semanticLabel: 'laws of software evolution',
          )*/
        ],
      ),
    );
  }
}
