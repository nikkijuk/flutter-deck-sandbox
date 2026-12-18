import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

class ThanksSlide extends FlutterDeckSlideWidget {
  const ThanksSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/thanks',
          title: 'Thanks!',
          preloadImages: {'assets/generalist_programmer.png'},
        ),
      );

  @override
  FlutterDeckSlide build(BuildContext context) {
    return FlutterDeckSlide.split(
      leftBuilder: (context) => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Thanks!', style: FlutterDeckTheme.of(context).textTheme.title),
          Text(
            'Questions?',
            style: FlutterDeckTheme.of(context).textTheme.subtitle,
          ),
        ],
      ),
      rightBuilder: (context) => Center(
        child: Image.asset(
          'assets/generalist_programmer.png',
          semanticLabel: 'Jukka & Niklas',
        ),
      ),
    );
  }
}
