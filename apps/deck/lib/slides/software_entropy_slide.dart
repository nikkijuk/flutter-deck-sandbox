import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

class SoftwareEntropySlide extends FlutterDeckSlideWidget {
  const SoftwareEntropySlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/genie',
          title: 'Genie',
          header: FlutterDeckHeaderConfiguration(
            title: 'Genie & Software Entropy',
          ),
          preloadImages: {'assets/features_futures.png'},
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
            '"It used to take us a hundred people 10 years to get to this absolute zero state where we can\'t make any changes without breaking something else. And now with AI, I can do this in the privacy of my own office, one person, one week and I can make a complete mess."',
            //'"The challenge of software development is balancing the investment between the next set of features and the futures which determine what it is that you can implement next. With the genie involved, the whole thing ramps up. The timelines are shorter."',
            '"There\'s a lot of things that you can do that moment between features that are going to add value to the project, because the economic value of a project is the sum of the features that it currently has and the futures, all the options for what it could do next."',
            '- Kent Beck | Software Engineering in the Age of AI | Prodacity 2026',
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
            'assets/features_futures.png',
            semanticLabel: 'features and futures',
          ),
          for (final quote in const [
            //'Intent Debt:	Goals, constraints, and business rationale are poorly captured, causing AI agents to drift from what the team actually meant to build.',
            'Architectural Debt:	Because LLMs have limited context windows and optimize for immediate local correctness, they create structural drift and tangled dependencies across larger systems.',
            //'Cognitive Debt: The erosion of human thinking skills and shared mental models. Shows up as slow onboarding, a low "bus factor," and developers who cannot explain or debug code they generated.',
            'Comprehension Debt: The growing deficit between the sheer volume of AI-generated code in a repository and any human'
                's ability to read, verify, and comprehend it.',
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
