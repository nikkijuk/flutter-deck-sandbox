import 'package:deck/palette.dart';
import 'package:deck/widgets/deck_widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';
import 'package:material_ui/material_ui.dart';

const modulith_dirs = '''
repository_root/
├─ pubspec.yaml
├─ apps/
│     ├─ app/
│     └─ widgetbook/
└─ packages/
       ├─ features/
       ├─ domain/
       ├─ repositories/
       ├─ services/
       └─ design_system/
''';

const example_module_dirs = '''
repository_root/
  └─ packages/
       └─ features/
            └─ authentication/
                  ├─ pubspec.yaml
                  └─ lib/
                       ├─ src/
                       │    └─ impl.dart
                       └─ authentication.dart
''';

List<FlutterDeckSlideWidget> modulithSlides() => [
  contentSlide(
    route: '/modulith',
    title: 'Packages / Modules (Flutter Modulith)',
    notes: '''
    ''',
    builder: (context, step) => const TwoColumns(
      left: [DirectoryTree(modulith_dirs)],
      right: [
        Text(
          'Independent Dart packages (modules) are separated from app (shell). Package (module) is explicit architectural boundary rather than just directory used to organize code. Agents are fenced.',
          style: Styles.body,
        ),
      ],
    ),
  ),
  contentSlide(
    route: '/example_module',
    title: 'Example: Authentication module',
    notes: '''
    ''',
    builder: (context, step) => const TwoColumns(
      left: [DirectoryTree(example_module_dirs)],
      right: [
        Text(
          'Authentication is a module for user identification. authentication.dart is public API. `lib/src` contains private implementation classes. `pubspec.yaml` defines dependencies',
          style: Styles.body,
        ),
      ],
    ),
  ),
];
