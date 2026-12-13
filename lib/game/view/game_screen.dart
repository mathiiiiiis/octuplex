import 'package:material_ui/material_ui.dart';

import 'package:octuplex/game/core/board/board.dart';
import 'package:octuplex/game/view/board/board_view.dart';
import 'package:octuplex/game/view/board/flat_palette.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  static final _board = Board.empty(8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FlatPalette.background,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: BoardView(board: _board),
          ),
        ),
      ),
    );
  }
}
