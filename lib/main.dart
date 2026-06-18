import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';

void main() {
  // ProviderScope, Riverpod'un uygulama genelinde çalışmasını sağlar.
  runApp(const ProviderScope(child: TaskTrackerApp()));
}
