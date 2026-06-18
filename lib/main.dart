import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'features/tasks/data/task_local_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await TaskLocalStorage.init();

  runApp(const ProviderScope(child: TaskTrackerApp()));
}
