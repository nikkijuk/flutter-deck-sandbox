import 'package:deck/palette.dart';
import 'package:deck/widgets/deck_widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';
import 'package:material_ui/material_ui.dart';

const arc42_dirs = '''
root/docs/arc42/
       ├── 01_introduction_and_goals.md
       ├── 02_constraints.md
       ├── 03_context_and_scope.md
       ├── 04_solution_strategy.md
       ├── 05_building_block_view.md 
       ├── 06_runtime_view.md
       ├── 07_deployment_view.md     
       ├── 08_crosscutting_concepts.md
       ├── 09_architecture_decisions/ 
       ├── 10_quality_requirements.md
       ├── 11_risks_and_technical_debt.md
       └── 12_glossary.md
''';

/*
const arc42_dirs = '''
my-flutter-monorepo/
├── docs/
│   └── arc42/
│       ├── index.md
│       ├── 01_introduction_and_goals.md
│       ├── 02_constraints.md
│       ├── 03_context_and_scope.md
│       ├── 04_solution_strategy.md
│       ├── 05_building_block_view.md
│       ├── 06_runtime_view.md
│       ├── 07_deployment_view.md
│       ├── 08_crosscutting_concepts.md
│       ├── 09_architecture_decisions/
│       ├── 10_quality_requirements.md
│       ├── 11_risks_and_technical_debt.md
│       ├── 12_glossary.md
│       └── diagrams/ # C4 / PlantUML / Mermaid
''';

 */

List<FlutterDeckSlideWidget> arc42Slides() => [
  contentSlide(
    route: '/arc42',
    title: 'ARC42 Documentation Structure',
    notes: '''
    ''',
    builder: (context, step) => const TwoColumns(
      left: [DirectoryTree(arc42_dirs)],
      right: [
        Text(
          'ARC42 is a template for documenting software architecture. It provides a structured approach to capture and communicate architectural decisions. Chapter 5 maps 1:1 to apps/ & packages/. Chapter 9 defines architectural constraints.',
          style: Styles.body,
        ),
      ],
    ),
  ),
];
