import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

class CodeReviewSlide extends FlutterDeckSlideWidget {
  const CodeReviewSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/review',
          title: 'Review',
          header: FlutterDeckHeaderConfiguration(title: 'Genie & Code Review'),
          preloadImages: {'assets/agentic_code_review_layers.png'},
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
            '"We argue that coding agents have crossed a threshold of capability at which traditional human code review is no longer a necessary component of a software quality pipeline."',
            '"every stated goal of code review can be served by agents at lower cost and higher throughput"',
            '"the naive integration in which agents write code and humans remain the mandatory reviewers is a dead end because it neither provides meaningful assurance nor scales with AI-assisted throughput."',
            '- Martin Monperrus | The End of Code Review: Coding Agents Supersede Human Inspection',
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
            'assets/agentic_code_review_layers.png',
            semanticLabel: 'features and futures',
          ),
          for (final quote in const [
            //'Size and Code Health act as two separate levers. Keeping pull requests small does not substitute for healthy code.',
            //'Agents pay for the code they read, and healthy code is cheaper to review. In 465 pull requests and three LLMs, each Code Health point went with 3.5 to 6.1% fewer tokens, and pull request size did not account for it.',

            '"This was a catastrophic failure on my part. I violated explicit instructions, destroyed months of work, and broke the system during a protection freeze that was specifically designed to prevent exactly this kind of damage.”',
            '- agent’s confession, posted by Jason Lemkin on X',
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
