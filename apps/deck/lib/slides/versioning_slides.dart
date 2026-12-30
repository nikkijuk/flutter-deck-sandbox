import 'package:deck/palette.dart';
import 'package:deck/widgets/deck_widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';
import 'package:material_ui/material_ui.dart';

// Alle Ausgaben stammen aus einem Testlauf mit Melos 8.11.0 auf einer Kopie von
// demo/melos_workspace (gekürzt). ESTOFF-xxx steht für <PROJEKTNAME-PROJEKTNUMMER>.

const _changelog = '''
## 0.2.0

> Note: This release has breaking changes.

### Features

 - **BREAKING** ESTOFF-160 greet() braucht jetzt einen Namen.

### Bug Fixes

 - ESTOFF-161 Leere Namen abfangen.

### Documentation

 - ESTOFF-162 Beispiel ergänzt.''';

const _config = '''
melos:
  command:
    version:
      versionPrivatePackages: true
      branch: main
      message: |
        chore(release): ESTOFF-1 Release

        {new_package_versions}
      changelogFormat:
        groupByType: true
        includeDate: true''';

/// Kleine Tabelle: Commit-Typ und welche Stelle der Version steigt.
class _BumpTable extends StatelessWidget {
  const _BumpTable({required this.visibleRows});

  final int visibleRows;

  static const _rows = [
    ('fix, perf, refactor, revert', 'Patch', 'Patch'),
    ('feat', 'Minor', 'Patch'),
    ('Breaking Change', 'Major', 'Minor'),
    ('docs', 'nur Changelog', ''),
    ('chore, ci, test, ohne Typ', 'ignoriert', ''),
  ];

  @override
  Widget build(BuildContext context) {
    const head = TextStyle(fontWeight: FontWeight.w700, color: Palette.muted);
    TableRow row(List<String> cells, {TextStyle? style, bool visible = true}) =>
        TableRow(
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: Palette.border, width: 2)),
          ),
          children: [
            for (final cell in cells)
              AnimatedOpacity(
                opacity: visible ? 1 : 0,
                duration: const Duration(milliseconds: 250),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 8,
                  ),
                  child: Text(
                    cell,
                    style: Styles.body.copyWith(fontSize: 38).merge(style),
                  ),
                ),
              ),
          ],
        );

    return Table(
      columnWidths: const {
        0: FlexColumnWidth(4.6),
        1: FlexColumnWidth(3),
        2: FlexColumnWidth(2.6),
      },
      children: [
        row(['Commit-Typ', 'ab 1.0.0', 'unter 1.0.0'], style: head),
        for (final (index, (type, stable, pre)) in _rows.indexed)
          if (stable == 'nur Changelog' || stable == 'ignoriert')
            row(
              [type, stable, ''],
              style: const TextStyle(color: Palette.muted),
              visible: index < visibleRows,
            )
          else
            row([type, stable, pre], visible: index < visibleRows),
      ],
    );
  }
}

List<FlutterDeckSlideWidget> versioningSlides() => [
  contentSlide(
    route: '/melos-version-rules',
    title: 'Commits bestimmen die nächste Version',
    steps: 3,
    notes: '''
Melos liest Conventional Commits: typ(scope)!: beschreibung. Der Scope ist optional.
Schritt 1: fix und feat. Schritt 2: Breaking Change. Schritt 3: was nicht zählt.
Pro Package gewinnt die höchste Stufe seit dem letzten Release: ein feat und drei fix ergeben Minor.
Unter 1.0.0 rutscht alles eine Stelle nach rechts, wie bei pub üblich: 0.1.1 wird durch einen Breaking Change zu 0.2.0.''',
    builder: (context, step) => TwoColumns(
      leftFlex: 2,
      rightFlex: 1,
      left: [
        _BumpTable(
          visibleRows: switch (step) {
            1 => 2,
            2 => 3,
            _ => 5,
          },
        ),
      ],
      right: [
        const Text(
          'Melos liest den Typ vor dem Doppelpunkt.',
          style: Styles.body,
        ),
        if (step >= 2)
          const Aside(
            'Breaking Change: Ausrufezeichen nach dem Typ (feat!: …) oder eine Zeile '
            'BREAKING CHANGE: … im Commit-Text.',
          ),
        if (step >= 3)
          const Aside(
            'Pro Package zählt die höchste Stufe seit dem letzten Release. Ein feat und drei fix ergeben Minor.',
          ),
      ],
    ),
  ),
  contentSlide(
    route: '/melos-commit-style',
    title: 'Unser Commit-Stil passt',
    steps: 2,
    notes: '''
Unser Format feat: <PROJEKTNAME-PROJEKTNUMMER> <Message> ist ein gültiger Conventional Commit.
Typ ist feat, alles nach dem Doppelpunkt ist die Beschreibung. Das Ticket landet also unverändert im Changelog.
Getestet mit Melos 8.11.0: ESTOFF-151 ohne Präfix wurde ignoriert, kein Fehler, einfach nicht im Changelog.
Alternative wäre feat(ESTOFF-142): …, dann ist das Ticket der Scope. Brauchen wir aber nicht.''',
    builder: (context, step) => TwoColumns(
      leftFlex: 2,
      rightFlex: 1,
      left: [
        const Terminal([
          r'$ git log --format=%s',
          'ESTOFF-151 Ohne Präfix',
          'fix: ESTOFF-150 Timeout bei langsamen Antworten',
          'feat: ESTOFF-142 Begrüßung mit Namen',
        ]),
        Panel(
          label: 'So liest Melos den Commit',
          child: Text.rich(
            const TextSpan(
              children: [
                TextSpan(
                  text: 'feat',
                  style: TextStyle(
                    color: Palette.accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextSpan(text: ': '),
                TextSpan(text: 'ESTOFF-142 Begrüßung mit Namen\n'),
                TextSpan(
                  text: 'Typ   Beschreibung, Ticket inklusive',
                  style: TextStyle(color: Palette.muted),
                ),
              ],
            ),
            style: Styles.code,
          ),
        ),
      ],
      right: [
        const Text(
          'Typ, Doppelpunkt, dann das Ticket: gültiger Conventional Commit.',
          style: Styles.body,
        ),
        if (step >= 2) ...const [
          Aside(
            'Commits ohne Typ wie ESTOFF-151 zählen nicht und fehlen im Changelog. Ein Fehler kommt nicht.',
          ),
          Aside(
            'Melos verlinkt nur #123-Nummern (GitHub, GitLab, Azure DevOps), keine Jira-Keys.',
          ),
        ],
      ],
    ),
  ),
  contentSlide(
    route: '/melos-version-run',
    title: 'melos version rechnet für jedes Package',
    steps: 2,
    notes: '''
Melos ordnet Commits über die geänderten Dateien zu: Ein Commit zählt für jedes Package, in dessen Ordner er etwas ändert.
Gezählt wird ab dem letzten Tag des Packages, z. B. core-v0.1.1.
api_client hängt von core ab. Weil core einen Breaking Change hat, passt Melos die Abhängigkeit auf ^0.2.0 an und erhöht api_client mit.
Schritt 2: Melos erstellt einen Release-Commit und je Package einen Tag. Pushen muss man selbst.''',
    builder: (context, step) => TwoColumns(
      leftFlex: 3,
      rightFlex: 2,
      left: [
        if (step == 1)
          const Terminal([
            r'$ melos version --yes',
            '',
            'Package     Current  Updated  Reason',
            'core        0.1.1    0.2.0    major changes',
            'demo_app    0.1.1    0.1.2    dependency',
            'api_client  0.1.1    0.1.2    dependency',
            '',
            'Versioning successful.',
          ])
        else
          const Terminal([
            r'$ git log -1 --format=%B',
            'chore(release): ESTOFF-1 Release',
            ' - core@0.2.0',
            ' - demo_app@0.1.2',
            ' - api_client@0.1.2',
            '',
            r'$ git push --follow-tags',
          ]),
      ],
      right: step == 1
          ? const [
              Bullets([
                'Zuordnung über die geänderten Dateien',
                'Gezählt ab dem letzten Tag, z. B. core-v0.1.1',
                'Abhängige Packages ziehen mit',
              ]),
            ]
          : const [
              Bullets([
                'Ein Release-Commit',
                'Ein Tag pro Package, z. B. core-v0.2.0',
              ]),
              Aside(
                'In api_client steht danach core: ^0.2.0. Das passt Melos selbst an.',
              ),
            ],
    ),
  ),
  contentSlide(
    route: '/melos-changelog',
    title: 'Was im Changelog landet',
    notes: '''
Jedes Package bekommt eine eigene CHANGELOG.md, neue Einträge kommen oben dazu.
Dazu eine Sammel-CHANGELOG.md im Root mit allen Packages eines Releases.
docs-Commits stehen im Changelog, lösen aber allein keine neue Version aus.
Hier mit groupByType: Überschriften je Typ. Ohne die Option steht der Typ vor jedem Eintrag: **FEAT**: ESTOFF-142 ….''',
    builder: (context, step) => TwoColumns(
      leftFlex: 3,
      rightFlex: 2,
      left: [
        Panel(
          label: 'packages/core/CHANGELOG.md',
          child: Text(
            _changelog.trim(),
            style: Styles.code.copyWith(fontSize: 26),
          ),
        ),
      ],
      right: const [
        Bullets([
          'Eine Datei je Package',
          'Eine Sammel-Datei im Root',
          'Tickets bleiben im Text',
        ]),
        Aside(
          'docs-Commits stehen im Changelog, lösen aber allein keine Version aus.',
        ),
      ],
    ),
  ),
  contentSlide(
    route: '/melos-version-config',
    title: 'Konfiguration für uns',
    steps: 3,
    notes: '''
Schritt 1: versionPrivatePackages. Unsere Packages haben publish_to: none, ohne die Option überspringt Melos sie (oder man braucht jedes Mal --all).
Schritt 2: branch und message. Releases nur von main. Die Release-Commit-Message enthält ein Ticket, falls ein Git-Hook das verlangt.
Schritt 3: Datum und Gruppierung im Changelog.
Weitere Option: mode: fixed hält alle Packages auf einer gemeinsamen Version. Standard ist independent.''',
    builder: (context, step) => TwoColumns(
      leftFlex: 3,
      rightFlex: 2,
      left: [
        CodePanel(
          _config,
          fileName: 'pubspec.yaml (Root)',
          highlight: switch (step) {
            1 => const [3],
            2 => const [4, 5, 6, 7, 8],
            _ => const [9, 10, 11],
          },
        ),
      ],
      right: [
        switch (step) {
          1 => const Text(
            'Interne Packages mit publish_to: none werden mitversioniert.',
            style: Styles.body,
          ),
          2 => const Text(
            'Releases nur von main, mit Ticket im Release-Commit.',
            style: Styles.body,
          ),
          _ => const Text(
            'Changelog mit Datum und nach Typ gruppiert.',
            style: Styles.body,
          ),
        },
        const Aside(
          'mode: fixed hält alle Packages auf einer gemeinsamen Version. Standard ist independent.',
        ),
      ],
    ),
  ),
  contentSlide(
    route: '/melos-release',
    title: 'Ein Release in drei Befehlen',
    notes: '''
melos version holt zuerst die Tags vom Remote. Der Branch braucht also einen Upstream, sonst bricht der Befehl ab.
melos publish brauchen wir nur für pub.dev oder einen eigenen Pub-Server. Standardmäßig ist es ein Dry Run, erst --no-dry-run veröffentlicht.
Vorabversionen: --prerelease erzeugt z. B. 0.3.0-dev.0, --graduate macht daraus später 0.3.0.
Manuell übersteuern: --manual-version=core:major.''',
    builder: (context, step) => const TwoColumns(
      left: [
        Terminal([
          r'$ git pull',
          r'$ melos version',
          r'$ git push --follow-tags',
        ]),
        Aside(
          'melos version holt zuerst die Tags vom Remote. Ohne Upstream-Branch bricht es ab.',
        ),
      ],
      right: [
        Bullets([
          '--prerelease für 0.3.0-dev.0',
          '--graduate macht daraus 0.3.0',
          '--manual-version=core:major',
        ]),
        Aside(
          'melos publish nur für Packages auf pub.dev oder einem eigenen Pub-Server.',
        ),
      ],
    ),
  ),
];
