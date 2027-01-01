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
    route: '/modularity-options',
    title: 'Convention vs. compiler enforcement',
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
];
