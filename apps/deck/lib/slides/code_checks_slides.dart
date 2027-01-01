import 'package:deck/widgets/deck_widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';

List<FlutterDeckSlideWidget> codeChecksSlides() => [
  contentSlide(
    route: '/code-checks',
    title: 'fail on "all" errors and warnings',
    steps: 5,
    notes: '''
    ''',
    builder: (context, step) => Bullets(visible: step, const [
      'Let changes over module boundaries break compilation',
      'Enforce immutable data, null safety, static typing, use interfaces',
      'Use code generation as much as possible, let generation fail',
      'Keep test coverage over 90%, review manually changes to tests',
      'Make sure that generator, compiler, linter and test errors are used as agent input.',
    ]),
  ),
];
