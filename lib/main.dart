import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_generator/core/singleton/global_providers.dart';
import 'package:music_generator/core/theme/app_theme.dart';
import 'package:music_generator/presentation/navigation/app_router.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive for local storage
  final container = ProviderContainer();
  final savedTracksRepo = container.read(savedTracksRepositoryProvider);
  await savedTracksRepo.init();
  container.dispose();
  
  runApp(const ProviderScope(child: MusicGeneratorApp()));
}


class MusicGeneratorApp extends ConsumerWidget {
  const MusicGeneratorApp({super.key});

  static final AppRouter _router = AppRouter();

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return MaterialApp(
      title: 'Music Generator',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: buildAppTheme(Brightness.light),
      darkTheme: buildAppTheme(Brightness.dark),
      onGenerateRoute: _router.onGenerateRoute,
    );
  }
}