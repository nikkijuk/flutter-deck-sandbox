import 'package:deck/palette.dart';
import 'package:deck/slides/versioning_slides.dart';
import 'package:deck/widgets/deck_widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';
import 'package:material_ui/material_ui.dart';

//

const _rootPubspec = '''
name: demo_workspace
publish_to: none

environment:
  sdk: ^3.11.0

workspace:
  - apps/*
  - packages/*

dev_dependencies:
  melos: ^8.11.0''';

const _memberPubspec = '''
name: api_client
version: 0.1.0
publish_to: none
resolution: workspace

environment:
  sdk: ^3.11.0

dependencies:
  core: ^0.1.0''';

const _scripts = '''
melos:
  scripts:
    test:
      description: Alle Tests
      exec: dart test
      packageFilters:
        dirExists: test''';

List<FlutterDeckSlideWidget> moduleSlides() => [
  sectionSlide(
    route: '/melos',
    title: 'Melos',
    subtitle: 'Viele Packages, ein Workspace',
    speaker: 'Niklas',
    notes: 'Wir gehen den Getting-Started-Guide von melos.invertase.dev durch, anhand eines kleinen Demo-Workspace.',
  ),
  contentSlide(
    route: '/melos-problem',
    title: 'Split-Packages kosten Zeit',
    steps: 4,
    notes: '''
Frage in die Runde: Wer kennt das?
Beispiel: Eine Änderung in core, die api_client und die App betrifft, braucht bei getrennten Repos drei PRs in der richtigen Reihenfolge.''',
    builder: (context, step) => Bullets(visible: step, const [
      'Eine Änderung an core zieht sich durch mehrere Packages und Pull Requests',
      'Zum lokalen Testen braucht es dependency_overrides',
      'pub get, Tests und Analyse laufen pro Package einzeln',
      'Versionen und Changelogs werden von Hand gepflegt',
    ]),
  ),
  contentSlide(
    route: '/melos-vs-pub',
    title: 'Pub Workspaces verlinken | Melos',
    notes: '''
Wichtig zur Einordnung: Seit Dart 3.6 können Pub Workspaces das Verlinken selbst. Melos baut darauf auf.
melos bootstrap ist deshalb laut Doku nicht mehr zwingend nötig, ein pub get reicht zum Verlinken.''',
    builder: (context, step) => const TwoColumns(
      leftFlex: 1,
      rightFlex: 1,
      left: [
        Topic('Pub Workspaces', [
          Bullets([
            'Lokale Packages finden sich ohne Overrides',
            'Ein pub get für alle Packages',
            'Eine gemeinsame pubspec.lock',
          ]),
        ]),
      ],
      right: [
        Topic('Melos', [
          Bullets([
            'Befehle in allen oder gefilterten Packages ausführen',
            'Eigene Scripts für Team und CI',
            'Versionen, Changelogs und Publishing',
          ]),
        ]),
      ],
    ),
  ),
  contentSlide(
    route: '/melos-install',
    title: '1. Melos aktivieren',
    notes: '''
Global aktivieren, damit melos direkt aufrufbar ist. Im Workspace kommt Melos zusätzlich als dev_dependency dazu (nächste Folie).
Ohne globale Installation geht auch: dart run melos <befehl>.''',
    builder: (context, step) => const TwoColumns(
      left: [
        Terminal([r'$ dart pub global activate melos']),
        Panel(
          label: 'Empfohlene Struktur',
          child: Text(
            'demo_workspace/\n'
            '├─ pubspec.yaml\n'
            '├─ apps/\n'
            '│  └─ demo_app/\n'
            '└─ packages/\n'
            '   ├─ api_client/\n'
            '   └─ core/',
            style: Styles.code,
          ),
        ),
      ],
      right: [
        Text(
          'Apps und Packages liegen getrennt, die Konfiguration im Root.',
          style: Styles.body,
        ),
      ],
    ),
  ),
  contentSlide(
    route: '/melos-root',
    title: '2. Workspace im Root anlegen',
    steps: 2,
    notes: '''
Schritt 1: workspace listet die Mitglieder.
Schritt 2: Melos als dev_dependency. So nutzen alle und die CI dieselbe Version.
Die pubspec.lock gehört ins Git.''',
    builder: (context, step) => TwoColumns(
      left: [
        CodePanel(
          _rootPubspec,
          fileName: 'pubspec.yaml',
          highlight: step == 1 ? const [6, 7, 8] : const [10, 11],
        ),
      ],
      right: step == 1
          ? const [
              Text('workspace listet alle Mitglieder auf.', style: Styles.body),
            ]
          : const [
              Text('Melos kommt als dev_dependency dazu:', style: Styles.body),
              Terminal([r'$ dart pub add melos --dev']),
            ],
    ),
  ),
  contentSlide(
    route: '/melos-member',
    title: '3. Packages zu Mitgliedern machen',
    steps: 2,
    notes: '''
Eine Zeile pro Package: resolution: workspace.
Dann auf core zeigen: ganz normale Versionsangabe, kein path, kein Override. Pub nimmt trotzdem das lokale Package.''',
    builder: (context, step) => TwoColumns(
      left: [
        CodePanel(
          _memberPubspec,
          fileName: 'packages/api_client/pubspec.yaml',
          highlight: step == 1 ? const [3] : const [8, 9],
        ),
      ],
      right: step == 1
          ? const [Text('Eine Zeile pro Package reicht.', style: Styles.body)]
          : const [
              Text(
                'core wird lokal aufgelöst, ohne path und ohne Override.',
                style: Styles.body,
              ),
              Aside(
                'Alle Packages teilen sich eine Auflösung. Ihre Versionsgrenzen müssen also zusammenpassen.',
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
    route: '/melos-scripts',
    title: 'Ein Befehl testet alle Packages',
    notes: '''
LIVE-DEMO möglich: "dart run melos run test --no-select".
exec läuft pro Package, run läuft einmal im Root.
demo_app hat keinen test-Ordner und wird deshalb übersprungen.''',
    builder: (context, step) => const TwoColumns(
      leftFlex: 1,
      rightFlex: 1,
      left: [CodePanel(_scripts, fileName: 'pubspec.yaml (Root)')],
      right: [
        Terminal([
          r'$ melos run test --no-select',
          '',
          r'$ melos exec',
          '  └> dart test',
          '     └> RUNNING (in 2 packages)',
          '',
          '[core]: +1: All tests passed!',
          '[api_client]: +1: All tests passed!',
        ]),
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
  ...versioningSlides(),
  contentSlide(
    route: '/melos-fazit',
    title: 'Lohnt sich das für uns?',
    notes: '''
Ehrlich bleiben: Der Nutzen hängt daran, ob wir Packages in ein gemeinsames Repo legen wollen.
Vorschlag: Mit zwei oder drei Packages testen, die sich ohnehin immer gemeinsam ändern.
Überleitung: Für alles, was in eigenen Repos bleibt, gibt es das Plugin.''',
    builder: (context, step) => const TwoColumns(
      leftFlex: 1,
      rightFlex: 1,
      left: [
        Topic('Dafür spricht', [
          Bullets([
            'Eine Änderung über mehrere Packages passt in einen Pull Request',
            'Lokale Packages ohne Overrides',
            'Gleiche Befehle lokal und in der CI',
          ]),
        ]),
      ],
      right: [
        Topic('Das müssen wir klären', [
          Bullets([
            'Die Packages müssen in ein gemeinsames Repo',
            'Alle brauchen kompatible Abhängigkeiten',
            'CI und Zugriffsrechte ändern sich',
          ]),
        ]),
      ],
    ),
  ),
];
