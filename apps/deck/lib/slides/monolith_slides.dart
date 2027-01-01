import 'package:deck/palette.dart';
import 'package:deck/widgets/deck_widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';
import 'package:material_ui/material_ui.dart';

const monolith_dirs = '''
repository_root/
├─ pubspec.yaml
├─ lib/
│     ├─ main.dart
│     ├─ features/
│     ├─ domain/
│     ├─ repositories/
│     ├─ services/
│     └─ design_system/
└─ widgetbook/
''';

List<FlutterDeckSlideWidget> monolithSlides() => [
  contentSlide(
    route: '/monotlith',
    title: 'Plain Folders (Feature-First Monolith)',
    notes: '''
    ''',
    builder: (context, step) => const TwoColumns(
      left: [DirectoryTree(monolith_dirs)],
      right: [
        Text(
          'Everything is in one place and easy to change. No enforced boundaries. Superior if there is only one developer. IMHO: Independently working AI agents counts as team of developers.',
          style: Styles.body,
        ),
      ],
    ),
  ),
];
