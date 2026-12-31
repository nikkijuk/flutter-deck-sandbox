import 'package:deck/palette.dart';
import 'package:deck/widgets/deck_widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';
import 'package:material_ui/material_ui.dart';

// Dateien und Ausgaben stammen (gekürzt) aus demo/melos_workspace.

const monolith_dirs = '''
repository_root/
├─ pubspec.yaml
├─ lib/
│  ├─ main.dart
│  ├─ features/
│  ├─ domain/
│  ├─ repositories/
│  └─ design_system/
└─ widgetbook/
''';

const modulith_dirs = '''
repository_root/
├─ pubspec.yaml
├─ apps/
│  ├─ app/
│  └─ widgetbook/
└─ packages/
   ├─ features/
   ├─ domain/
   ├─ repositories/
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
             │  └─ implementation.dart
             └─ authentication.dart
''';

List<FlutterDeckSlideWidget> directoriesSlides() => [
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
  contentSlide(
    route: '/modulith-definition',
    title: 'convention vs. compiler enforcement',
    steps: 4,
    notes: '''
    ''',
    builder: (context, step) => Bullets(visible: step, const [
      'Plain folders rely on developer discipline to keep features separate.',
      'Local packages use separate pubspec.yaml files and lib/src/ visibility rules to physically prevent cross-feature imports.',
      'You pay an upfront "architecture tax" for local packages, but you get compile-time enforcement of boundaries.',
      'Modules require workspace tooling (like Dart Pub Workspaces or Melos) to run pub get, analyze, and build_runner across all packages cleanly.',
      //'Sharing data between features requires a shared domain/core package or dependency injection in the app shell.',
    ]),
  ),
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
