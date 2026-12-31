import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

class TokenCostSlide extends FlutterDeckSlideWidget {
  const TokenCostSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/cost',
          title: 'Token Cost',
          header: FlutterDeckHeaderConfiguration(title: 'Genie & Token Cost'),
          preloadImages: {'assets/ai_code_review_cost.png'},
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
            '"Agentic code review is billed per token, and the obvious way to reduce the costs is to keep pull requests small. Pull request size is the strongest driver of cost in our data."',
            '"However, the 465 agent-authored pull requests from 246 repositories point to a second driver: the health of the code the agents have to read."',
            '"Size and Code Health act as two separate levers. Keeping pull requests small does not substitute for healthy code."',
            '- Markus Borg | CodeScene | Healthy code needs 22 to 35% fewer tokens for agentic code review.',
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
            'assets/ai_code_review_cost.png',
            semanticLabel: 'features and futures',
          ),
          for (final quote in const [
            'Agents pay for the code they read, and healthy code is cheaper to review.',
            'Each point of Code Health, CodeScenes code quality metric, was associated with 3.5 to 6.1% fewer tokens.',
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
