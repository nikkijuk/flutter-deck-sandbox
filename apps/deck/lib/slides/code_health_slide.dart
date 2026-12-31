import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

class CodeHealthSlide extends FlutterDeckSlideWidget {
  const CodeHealthSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/code-health',
          title: 'Code Health',
          header: FlutterDeckHeaderConfiguration(title: 'Genie & Healthy code'),
          preloadImages: {'assets/code_break_rate.png'},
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
            '"CodeHealth is an aggregated metric based on 25+ factors scanned from the source code. '
                //                'The code health factors correlate with increased maintenance costs and an increased risk for defects, and predicts whether AI agents will introduce defects or not. ',
                'Code above 9.0 is human-readable, code above 9.5 is AI-ready."',
            '"An agent session rarely touches a file once. It plans, writes, then keeps iterating across the same files and commits, and every extra pass is another chance for the code to drift out of shape while still reading as locally sound. A model checking its own output does not fix this: sounding certain and being correct are two different things."',
            //'“AI-assisted review” usually means one of two things: the model that generated the code is asked to critique it, or a second model takes a follow-up pass. Both produce probabilistic output - neither runs against a fixed threshold, and neither gives the same answer for the same diff twice."',
            '"Lint, tests, and coverage answer questions like does this violate a rule, did the suite pass, and is enough of the new code executed. CodeHealth answers a different question: how likely is the next change - human or agent - to succeed without adding complexity? Agents need both kinds of answers. Only one of them is a maintainability probability."',

            '- Adna Salkovic | CodeScene | Why AI Coding Agents Need a Deterministic Code Health Gate.',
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
            'assets/code_break_rate.png',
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
