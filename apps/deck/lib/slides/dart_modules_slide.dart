import 'package:deck/palette.dart';
import 'package:deck/widgets/deck_widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';
import 'package:material_ui/material_ui.dart';

class _ModularityTable extends StatelessWidget {
  const _ModularityTable({required this.visibleRows});

  final int visibleRows;

  static final _headers = ['Characteristic', 'Folders', 'Independent packages'];

  static const _rows = [
    ['Logical separation', '✅', '✅'],
    ['Separate `pubspec.yaml`', '❌', '✅'],
    ['Explicit package dependencies', '❌', '✅'],
    ['Independent package tests', 'Possible, but less isolated', '✅'],
    ['Separate dependency declarations', '❌', '✅'],
    ['Public API entry point', 'By convention', '✅'],
    ['Package-level dependency analysis', '❌', '✅'],
    ['Independent reuse', 'Requires extraction', '✅'],
    ['Independent publishing/versioning', '❌', '✅'],
    ['Setup and maintenance overhead', 'Low', 'Higher'],
    ['Strict internal encapsulation', '❌', '❌ / ✅=lint:implementation_imports'],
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
                    style: Styles.body.copyWith(fontSize: 18).merge(style),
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
        row(_headers, style: head),
        for (final (index, values) in _rows.indexed)
          row(values, visible: index < visibleRows),
      ],
    );
  }
}

List<FlutterDeckSlideWidget> dartModulesSlides() => [
  contentSlide(
    route: '/dart-modularity-comparison',
    title: 'Modularity comparison',
    steps: 11,
    notes: '''

    ''',
    builder: (context, step) => _ModularityTable(
      visibleRows: switch (step) {
        _ => step,
      },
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
