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
          'Independent Dart packages (modules) have `pubspec.yaml` and a public API. Modules become explicit architectural boundaries rather than just directories used to organize code. Agents are fenced.',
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
          'Authentication directory is architectural boundary. authentication.dart is public interface. `lib/src` contains private implementation. `pubspec.yaml` defines dependencies',
          style: Styles.body,
        ),
      ],
    ),
  ),
  contentSlide(
    route: '/melos-bootstrap',
    title: '4. Bootstrap',
    notes: '''
LIVE-DEMO möglich: cd demo/melos_workspace, dann "dart run melos bootstrap".
Danach in core die Begrüßung ändern und "dart run apps/demo_app/bin/demo_app.dart" starten: Die Änderung ist sofort sichtbar.''',
    builder: (context, step) => const TwoColumns(
      left: [
        Terminal([
          r'$ melos bootstrap',
          '',
          'Running "dart pub get" in workspace...',
          '  > SUCCESS',
          '',
          'Generating IntelliJ IDE files...',
          '  > SUCCESS',
          '',
          ' -> 3 packages bootstrapped',
        ]),
      ],
      right: [
        Bullets([
          'Installiert alle Abhängigkeiten',
          'Gleicht gemeinsame Versionen ab, falls konfiguriert',
          'Führt eigene Hooks aus, z. B. Codegenerierung',
        ]),
        Aside(
          'Kurzform: melos bs. Zum reinen Verlinken reicht seit Pub Workspaces auch pub get.',
        ),
      ],
    ),
  ),
  contentSlide(
    route: '/melos-filter',
    title: 'Filter sparen Zeit in der CI',
    notes: '''
Der spannendste Filter ist --diff zusammen mit --include-dependents: nur geänderte Packages und alles, was davon abhängt.
Die Filter funktionieren auch bei bootstrap, exec und list.''',
    builder: (context, step) => const TwoColumns(
      left: [
        Terminal([
          '# Wer nutzt core?',
          r'$ melos list --depends-on=core',
          'api_client',
          'demo_app',
          '',
          '# Nur prüfen, was der Branch betrifft',
          r'$ melos analyze \',
          r'    --diff=origin/main...HEAD \',
          r'    --include-dependents',
        ]),
      ],
      right: [
        Bullets([
          '--scope und --ignore nach Name',
          '--flutter und --no-flutter nach SDK',
          '--diff nach Git-Änderungen',
        ]),
        Aside('melos list --graph gibt den Abhängigkeitsgraphen als JSON aus.'),
      ],
    ),
  ),
];
