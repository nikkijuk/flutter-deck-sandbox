import 'package:deck/palette.dart';
import 'package:deck/widgets/deck_widgets.dart';
import 'package:flutter_deck/flutter_deck.dart';
import 'package:material_ui/material_ui.dart';

const openspec_dirs = '''
repository_root/
    └── openspec/                        
         ├── config.yaml                  
         ├── specs/                       
         │    └── authentication/
         │          └── spec.yaml
         ├── changes/
         │    └── add-passkey-support/
         │          ├── .openspec.yaml
         │          ├── design.yaml
         │          ├── proposal.yaml
         │          └── tasks.yaml
         └── archive/
''';

List<FlutterDeckSlideWidget> openspecSlides() => [
  contentSlide(
    route: '/openspec',
    title: 'Specs, changes, archive, ..',
    notes: '''
    ''',
    builder: (context, step) => const TwoColumns(
      left: [DirectoryTree(openspec_dirs)],
      right: [
        Text(
          'OpenSpec organises work around a proposed change. Its default loop is Explore, Propose, Review, Apply, and Archive. The main artifacts live in openspec/changes/<change>/. openspec/specs/ holds the current agreed system behaviour.',
          style: Styles.body,
        ),
      ],
    ),
  ),
];
