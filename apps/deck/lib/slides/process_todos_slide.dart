import 'package:deck/widgets/deck_widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

List<FlutterDeckSlideWidget> processTodoSlides() => [
  contentSlide(
    route: '/process-todos',
    title: 'Process todos',
    steps: 2,
    notes: '''

    ''',
    builder: (context, step) => Bullets(visible: step, const [
      'define arc42 conventions',
      'define specification format'
      'define desired app architecture',
      'select and create skills'

])
)
];