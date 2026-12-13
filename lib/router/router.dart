import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:octuplex/game/view/game_screen.dart';
import 'package:octuplex/router/routes.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: Routes.game,
    routes: [
      GoRoute(
        path: Routes.game,
        builder: (context, state) => const GameScreen(),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
