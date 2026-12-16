import 'package:assignment/app/themes/riverpod/theme_notifier.dart';
import 'package:assignment/app/themes/riverpod/theme_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final themeProvider = NotifierProvider<ThemeNotifier, ThemeState>(
  ()=>ThemeNotifier()
);