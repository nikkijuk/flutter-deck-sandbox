import 'package:flutter/widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

class SoftwareArchitectureSlide extends FlutterDeckSlideWidget {
  const SoftwareArchitectureSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/architecture',
          title: 'Architecture',
          header: FlutterDeckHeaderConfiguration(title: 'Genie & Architecture'),
          preloadImages: {'assets/agent_context_solution.png'},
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
            '"Wenn ich praktisch mein arc42 auch direkt, also – ist so mein Gedanke – in Zukunft immer als Teil meiner Codebase habe, dann habe ich, egal in welcher Umgebung ich bin, einen Coding Agent, der als Kontext nicht nur den Code hat, sondern auch mein arc42."',
            //'Und dann kann ich dem ganz andere Dinge sagen. Ja, dann muss ich dem nicht mehr alles lang und breit erklären. Ich sag: „Hier ist ein ADR, da ist ein Konzept, das haben wir übrigens da schon so umgesetzt."',
            '"Und jetzt – da verlassen wir bei arc42 halt schnell den Template-Gedanken und kommen eher zum Prozess oder Vorgehen."',
            '- Gernot Starke | Arc42 meets LLMs: Ein Blick in die Zukunft',
            '',
            '"What agents need from documentation is what human engineers need: constraints they must not violate, decisions that were already made and why, interfaces they can rely on without reading the implementation. Arc42 already has slots for all of it."',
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
            'assets/agent_context_solution.png',
            semanticLabel: 'features and futures',
          ),
        ],
      ),
    );
  }
}
