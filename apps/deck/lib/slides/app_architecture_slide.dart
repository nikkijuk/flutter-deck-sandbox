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
            'The recommended way to architect a Flutter app.',
            'Every feature in an application will contain one view to describe the UI and one view model to handle logic, one or more repositories as the sources of truth for your application data, and zero or more services that interact with external APIs, like client servers and platform plugins.',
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
