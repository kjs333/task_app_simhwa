import 'package:go_router/go_router.dart';
import 'package:task_app_simhwa/ui/detail/view/detail_page.dart';
import 'package:task_app_simhwa/ui/home/view/home_page.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => HomePage(titleName: "???'s Task"),
      routes: [
        GoRoute(
          path: ':id',
          builder: (context, state) {
            final id = state.pathParameters['id'] ?? '';
            return ToDoDetailPage(id: id);
          },
        ),
      ],
    ),
  ],
  initialLocation: '/',
);
