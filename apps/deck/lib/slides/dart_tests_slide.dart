import 'package:deck/palette.dart';
import 'package:deck/widgets/deck_widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';
import 'package:material_ui/material_ui.dart';

class _TestsTable extends StatelessWidget {
  const _TestsTable({required this.visibleRows});

  final int visibleRows;

  static final _headers = ['Type / Environment', 'Evaluates', 'Speed / Cost'];

  static const _rows = [
    ['Unit tests (Dart only)', 'Functions or single class', 'fastest'],
    ['Widget tests (Headless flutter)', 'Single or set of widgets', 'fast'],
    ['Golden tests (Headless flutter)', 'Rendered UI pixels', 'medium'],
    ['State management tests (Bloc & mocks)', 'State changes', 'medium'],
    ['Integration tests (Mocks and Fakes)', 'Multiple components', 'slow'],
    ['End-to-End tests (Staged app)', 'Multi-screen user flows', 'slowest'],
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

List<FlutterDeckSlideWidget> dartTestsSlides() => [
  contentSlide(
    route: '/dart-tests-comparison',
    title: 'Tests comparison',
    steps: 6,
    notes: '''

    ''',
    builder: (context, step) => _TestsTable(
      visibleRows: switch (step) {
        _ => step,
      },
    ),
  ),
];
