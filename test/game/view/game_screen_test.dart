import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:octuplex/game/core/board/board.dart';
import 'package:octuplex/game/state/game_controller.dart';
import 'package:octuplex/game/state/random_provider.dart';
import 'package:octuplex/game/view/board/board_view.dart';
import 'package:octuplex/game/view/game_screen.dart';
import 'package:octuplex/game/view/tray/draggable_tray_piece.dart';

void main() {
  Future<ProviderContainer> pumpGame(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 944);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final container = ProviderContainer(
      overrides: [randomProvider.overrideWithValue(Random(1))],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: GameScreen()),
      ),
    );
    return container;
  }

  Future<void> dragFirstPiece(WidgetTester tester, Offset to) async {
    final from = tester.getCenter(find.byType(DraggableTrayPiece).first);
    final gesture = await tester.startGesture(from);
    await gesture.moveBy(const Offset(0, -20));
    await tester.pump();
    await gesture.moveTo(to);
    await tester.pump();
    await gesture.up();
    await tester.pump();
  }

  testWidgets('dropping a piece on the board places it', (tester) async {
    final container = await pumpGame(tester);
    final board = tester.getRect(find.byType(BoardView));

    await dragFirstPiece(tester, Offset(board.center.dx, board.bottom - 1));

    final state = container.read(gameControllerProvider);
    expect(state.board, isNot(Board.empty(8)));
    expect(state.tray.first, isNull);
  });

  testWidgets('dropping a piece off the board puts it back', (tester) async {
    final container = await pumpGame(tester);
    final before = container.read(gameControllerProvider);

    await dragFirstPiece(tester, Offset(5, 5));

    expect(container.read(gameControllerProvider), same(before));
    expect(find.byType(DraggableTrayPiece), findsNWidgets(3));
  });
}
