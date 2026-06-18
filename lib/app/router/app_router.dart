import 'package:go_router/go_router.dart';

import '../../features/tasks/presentation/pages/tasks_page.dart';

final appRouter = GoRouter(
  routes: [GoRoute(path: '/', builder: (context, state) => const TasksPage())],
);
