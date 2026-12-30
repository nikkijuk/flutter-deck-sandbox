import 'package:deck/widgets/deck_widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

List<FlutterDeckSlideWidget> processTodoSlides() => [
  contentSlide(
    route: '/process-todos',
    title: 'Process todos',
    steps: 6,
    notes: '''

    ''',
    builder: (context, step) => Bullets(visible: step, const [
      'define desired app architecture',
      'define arc42 conventions',
      'define specification format',
      'select and create skills, tools and mcp servers',
      'set up linters, automation and evaluations',
      'make sure process is continuously refined',
    ]),
  ),
];
