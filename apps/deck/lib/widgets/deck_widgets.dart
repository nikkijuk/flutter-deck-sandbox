import 'package:deck/palette.dart';
import 'package:flutter_deck/flutter_deck.dart';
import 'package:material_ui/material_ui.dart';

/// Inhaltsfolie mit Überschrift. [builder] bekommt den aktuellen Schritt (ab 1).
FlutterDeckSlideWidget contentSlide({
  required String route,
  required String title,
  required String notes,
  required Widget Function(BuildContext context, int step) builder,
  int steps = 1,
}) {
  return FlutterDeckSlide.blank(
    configuration: FlutterDeckSlideConfiguration(
      route: route,
      title: title,
      speakerNotes: notes,
      steps: steps,
    ),
    builder: (context) => Padding(
      padding: const EdgeInsets.fromLTRB(80, 56, 80, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: Styles.title),
          const SizedBox(height: 44),
          Expanded(child: FlutterDeckSlideStepsBuilder(builder: builder)),
        ],
      ),
    ),
  );
}

/// Titelfolie eines Themenblocks.
FlutterDeckSlideWidget sectionSlide({
  required String route,
  required String title,
  required String subtitle,
  required String speaker,
  required String notes,
}) {
  return FlutterDeckSlide.blank(
    configuration: FlutterDeckSlideConfiguration(
      route: route,
      title: title,
      speakerNotes: notes,
    ),
    builder: (context) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 80),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Styles.title.copyWith(fontSize: 112)),
          const SizedBox(height: 28),
          Text(
            subtitle,
            style: Styles.body.copyWith(fontSize: 42, color: Palette.muted),
          ),
          const SizedBox(height: 56),
          Text(
            speaker,
            style: Styles.body.copyWith(
              color: Palette.accent,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    ),
  );
}

/// Links das Hauptelement (Code, Terminal), rechts Erklärungen.
class TwoColumns extends StatelessWidget {
  const TwoColumns({
    required this.left,
    required this.right,
    this.leftFlex = 11,
    this.rightFlex = 8,
    super.key,
  });

  final List<Widget> left;
  final List<Widget> right;
  final int leftFlex;
  final int rightFlex;

  @override
  Widget build(BuildContext context) {
    Widget column(List<Widget> children) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 28,
      children: children,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: leftFlex, child: column(left)),
        const SizedBox(width: 56),
        Expanded(flex: rightFlex, child: column(right)),
      ],
    );
  }
}

class Panel extends StatelessWidget {
  const Panel({required this.child, this.label, super.key});

  final String? label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Palette.panel,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Palette.border, width: 2),
      ),
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (label case final label?) ...[
              Text(
                label,
                style: Styles.code.copyWith(fontSize: 26, color: Palette.muted),
              ),
              const SizedBox(height: 14),
            ],
            child,
          ],
        ),
      ),
    );
  }
}

/// Codeblock mit Syntax-Highlighting; [highlight] sind 0-basierte Zeilen.
class CodePanel extends StatelessWidget {
  const CodePanel(
    this.code, {
    required this.fileName,
    this.highlight = const [],
    this.language = 'yaml',
    super.key,
  });

  final String code;
  final String fileName;
  final String language;
  final List<int> highlight;

  @override
  Widget build(BuildContext context) {
    return Panel(
      label: fileName,
      child: FlutterDeckCodeHighlightTheme(
        data: const FlutterDeckCodeHighlightThemeData(
          backgroundColor: Colors.transparent,
          textStyle: Styles.code,
        ),
        child: FlutterDeckCodeHighlight(
          code: code,
          language: language,
          highlightedLines: highlight,
        ),
      ),
    );
  }
}

class DirectoryPanel extends StatelessWidget {
  const DirectoryPanel({required this.child, this.label, super.key});

  final String? label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Palette.panel,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Palette.border, width: 2),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (label case final label?) ...[
              Text(
                label,
                style: Styles.directory.copyWith(
                  fontSize: 22,
                  color: Palette.muted,
                ),
              ),
              const SizedBox(height: 10),
            ],
            child,
          ],
        ),
      ),
    );
  }
}

/// Codeblock mit Syntax-Highlighting; [highlight] sind 0-basierte Zeilen.
class DirectoryTree extends StatelessWidget {
  const DirectoryTree(this.code, {this.highlight = const [], super.key});

  final String code;
  final List<int> highlight;

  @override
  Widget build(BuildContext context) {
    return DirectoryPanel(
      child: FlutterDeckCodeHighlightTheme(
        data: const FlutterDeckCodeHighlightThemeData(
          backgroundColor: Colors.transparent,
          textStyle: Styles.directory,
        ),
        child: FlutterDeckCodeHighlight(
          code: code,
          highlightedLines: highlight,
        ),
      ),
    );
  }
}

/// Terminal: Zeilen mit `$ ` und deren Fortsetzung (`    --`) sind Befehle, der Rest ist Ausgabe.
class Terminal extends StatelessWidget {
  const Terminal(this.lines, {super.key});

  final List<String> lines;

  static Color _colorOf(String line) {
    if (line.startsWith(r'$ ') || line.startsWith('    --'))
      return Palette.text;
    if (line.contains('SUCCESS') ||
        line.contains('passed') ||
        line.contains('successful')) {
      return Palette.success;
    }
    return Palette.muted;
  }

  @override
  Widget build(BuildContext context) {
    return Panel(
      label: 'Terminal',
      child: Text.rich(
        TextSpan(
          children: [
            for (final (index, line) in lines.indexed)
              TextSpan(
                text: index == lines.length - 1 ? line : '$line\n',
                style: TextStyle(color: _colorOf(line)),
              ),
          ],
        ),
        style: Styles.code,
      ),
    );
  }
}

/// Randinfo: gut zu wissen, aber nicht Teil der eigentlichen Anleitung.
class Aside extends StatelessWidget {
  const Aside(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Palette.aside.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Randinfo',
              style: Styles.small.copyWith(
                color: Palette.aside,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(text, style: Styles.small.copyWith(color: Palette.text)),
          ],
        ),
      ),
    );
  }
}

class Bullets extends StatelessWidget {
  const Bullets(this.items, {this.visible, super.key});

  final List<String> items;

  /// Anzahl sichtbarer Punkte; der Platz der übrigen bleibt reserviert.
  final int? visible;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 22,
      children: [
        for (final (index, item) in items.indexed)
          AnimatedOpacity(
            opacity: index < (visible ?? items.length) ? 1 : 0,
            duration: const Duration(milliseconds: 250),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 23, right: 22),
                  child: SizedBox.square(
                    dimension: 11,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Palette.accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
                Expanded(child: Text(item, style: Styles.body)),
              ],
            ),
          ),
      ],
    );
  }
}

/// Zwischenüberschrift plus Inhalt, z. B. für Gegenüberstellungen.
class Topic extends StatelessWidget {
  const Topic(this.heading, this.children, {super.key});

  final String heading;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          heading,
          style: Styles.body.copyWith(
            fontSize: 46,
            fontWeight: FontWeight.w700,
            color: Palette.accent,
          ),
        ),
        const SizedBox(height: 28),
        ...children,
      ],
    );
  }
}
