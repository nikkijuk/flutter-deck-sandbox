import 'package:deck/palette.dart';
import 'package:deck/widgets/deck_widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';
import 'package:material_ui/material_ui.dart';

class _LintsTable extends StatelessWidget {
  const _LintsTable({required this.visibleRows});

  final int visibleRows;

  static final _headers = ['Linting type', 'Evaluates', 'Product'];

  static const _rows = [
    ['Basic lints', 'Code violations', 'VGV lints'],
    ['State management lints', 'Bloc usage', 'Bloc lints'],
    ['Architectural lints', 'Static structure', 'DCM'],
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

List<FlutterDeckSlideWidget> dartLintsSlides() => [
  contentSlide(
    route: '/dart-lints-comparison',
    title: 'Lints comparison',
    steps: 6,
    notes: '''

    ''',
    builder: (context, step) => _LintsTable(
      visibleRows: switch (step) {
        _ => step,
      },
    ),
  ),
];
