import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:octuplex/game/core/board/board.dart';
import 'package:octuplex/game/core/board/position.dart';
import 'package:octuplex/game/core/rules/placement.dart';
import 'package:octuplex/game/state/game_controller.dart';
import 'package:octuplex/game/state/random_provider.dart';
import 'package:octuplex/game/view/board/board_ghost.dart';
import 'package:octuplex/game/view/board/board_view.dart';
import 'package:octuplex/game/view/game_over/game_over_overlay.dart';
import 'package:octuplex/game/view/game_screen.dart';
import 'package:octuplex/game/view/tray/draggable_tray_piece.dart';
import 'package:octuplex/game/view/tray/tray_view.dart';
import 'package:octuplex/l10n/localizations.dart';
import 'package:octuplex/theme/app_theme.dart';

void main() {
  Future<ProviderContainer> pumpGame(
    WidgetTester tester, {
    Size size = const Size(390, 944),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final container = ProviderContainer(
      overrides: [randomProvider.overrideWithValue(Random(1))],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: AppTheme.light,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: const GameScreen(),
        ),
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

  group('ghost', () {
    Future<TestGesture> hoverFirstPiece(WidgetTester tester, Offset to) async {
      final from = tester.getCenter(find.byType(DraggableTrayPiece).first);
      final gesture = await tester.startGesture(from);
      await gesture.moveBy(const Offset(0, -20));
      await tester.pump();
      await gesture.moveTo(to);
      await tester.pump();
      return gesture;
    }

    BoardGhost? ghostOf(WidgetTester tester) =>
        tester.widget<BoardView>(find.byType(BoardView)).ghost;

    testWidgets('shows where the piece will land', (tester) async {
      final container = await pumpGame(tester);
      final board = tester.getRect(find.byType(BoardView));

      final gesture = await hoverFirstPiece(
        tester,
        Offset(board.center.dx, board.bottom - 1),
      );
      final ghost = ghostOf(tester)!;
      await gesture.up();
      await tester.pump();

      final placed = container.read(gameControllerProvider).board;
      for (final cell in ghost.trayPiece.piece.cells) {
        expect(placed.blockAt(ghost.origin + cell), isNotNull);
      }
      expect(ghostOf(tester), isNull);
    });

    testWidgets('stays hidden off the board', (tester) async {
      await pumpGame(tester);

      final gesture = await hoverFirstPiece(tester, const Offset(5, 5));
      expect(ghostOf(tester), isNull);
      await gesture.up();
    });
  });

  testWidgets('landscape puts the board left of the tray', (tester) async {
    await pumpGame(tester, size: const Size(860, 385));
    final board = tester.getRect(find.byType(BoardView));
    final tray = tester.getRect(find.byType(TrayView));

    expect(board.right, lessThan(tray.left));
  });

  testWidgets('dropping a piece works in landscape', (tester) async {
    final container = await pumpGame(tester, size: const Size(860, 385));
    final board = tester.getRect(find.byType(BoardView));

    await dragFirstPiece(tester, Offset(board.center.dx, board.bottom - 1));

    expect(container.read(gameControllerProvider).tray.first, isNull);
  });

  group('landscape with a bottom inset', () {
    Future<void> expectLastRowReached(
      WidgetTester tester,
      double fingerY,
    ) async {
      tester.view.padding = const FakeViewPadding(bottom: 24);
      final container = await pumpGame(tester, size: const Size(860, 385));
      final board = tester.getRect(find.byType(BoardView));

      await dragFirstPiece(tester, Offset(board.center.dx, fingerY));

      final state = container.read(gameControllerProvider);
      expect(state.tray.first, isNull);
      expect(
        [
          for (var col = 0; col < 8; col++)
            state.board.blockAt(Position(col, 7)),
        ].nonNulls,
        isNotEmpty,
      );
    }

    testWidgets('a drop just below the board reaches the last row', (
      tester,
    ) async {
      await expectLastRowReached(tester, 348);
    });

    testWidgets('a drop inset the inset still lands', (tester) async {
      await expectLastRowReached(tester, 363);
    });
  });

  group('game over', () {
    void playUntilStuck(ProviderContainer container) {
      final controller = container.read(gameControllerProvider.notifier);
      while (!container.read(gameControllerProvider).isGameOver) {
        final state = container.read(gameControllerProvider);
        for (final (slot, trayPiece) in state.tray.indexed) {
          if (trayPiece == null) continue;
          final origin = [
            for (var row = 0; row < 8; row++)
              for (var col = 0; col < 8; col++) Position(col, row),
          ].where((p) => state.board.canPlace(trayPiece.piece, p)).firstOrNull;
          if (origin != null) {
            controller.place(slot, origin);
            break;
          }
        }
      }
    }

    testWidgets('shows the overlay once the game is over', (tester) async {
      final container = await pumpGame(tester);
      expect(find.byType(GameOverOverlay), findsNothing);

      playUntilStuck(container);
      await tester.pump();

      expect(find.byType(GameOverOverlay), findsOneWidget);
    });

    testWidgets('blocks dragging while the overlay is shown', (tester) async {
      final container = await pumpGame(tester);
      playUntilStuck(container);
      await tester.pump();
      final before = container.read(gameControllerProvider);

      final board = tester.getRect(find.byType(BoardView));
      await dragFirstPiece(tester, Offset(board.center.dx, board.bottom - 1));

      expect(container.read(gameControllerProvider), same(before));
    });

    testWidgets('play again starts a fresh game', (tester) async {
      final container = await pumpGame(tester);
      playUntilStuck(container);
      await tester.pump();

      await tester.tap(find.byType(FilledButton));
      await tester.pump();

      expect(find.byType(GameOverOverlay), findsNothing);
      expect(container.read(gameControllerProvider).board, Board.empty(8));
    });
  });
}
