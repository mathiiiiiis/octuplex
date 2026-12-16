import 'package:material_ui/material_ui.dart';
import 'package:octuplex/game/core/board/board.dart';
import 'package:octuplex/game/view/board/board_painter.dart';
import 'package:octuplex/theme/colors/octuplex_colors.dart';

class BoardView extends StatelessWidget {
  const BoardView({super.key, required this.board});

  final Board board;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: CustomPaint(
        painter: BoardPainter(board, OctuplexColors.of(context)),
      ),
    );
  }
}
