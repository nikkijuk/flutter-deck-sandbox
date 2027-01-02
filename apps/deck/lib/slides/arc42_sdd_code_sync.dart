import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

class Arc42SddCodeSlide extends FlutterDeckSlideWidget {
  const Arc42SddCodeSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/arc42-sdd-code-sync',
          title: 'Genie & Sources of Truth',
          header: FlutterDeckHeaderConfiguration(
            title: 'Genie & Sources of Truth',
          ),
          preloadImages: {'assets/arc42-sdd-code-process.png'},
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
            '"The core loop is non-negotiable: read the relevant context before acting, update the architectural rules and system patterns after acting. Code and documentation ship together or not at all."',
            '"SDD specs start at the feature level — they describe what to build, not why. Without anchoring to business objectives, OKRs, or architectural constraints, agents generate technically correct but strategically irrelevant code."',
            '"A spec cannot be compiled, tested, or deployed. A diagram cannot have a bug. The moment any artifact other than the code is treated as authoritative, you introduce a synchronization problem you can never fully close."',
            //'"Code is the only thing that executes. No document can contradict what the machine does. When a specification says one thing and the code does another, the specification is stale."',
            //'"if code is the source of truth, the context layer that makes code legible should live in the same place, maintained by the same workflow."',
            '- Markus Wondrak | From Wiki to Source: How arc42 Becomes the Context Layer for AI Agents.',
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
            'assets/arc42-sdd-code-process.png',
            semanticLabel: 'Arc42 overview',
          ),
          for (final quote in const [
            'The old criticism of documentation — it’s always out of date — becomes a system failure in agentic coding. If documentation drifts from the codebase, agents generate code against stale assumptions. The fix is to make the agent the maintainer: the workflow must enforce that documentation is updated alongside the implementation — not as a parallel task, but as the same commit.',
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
