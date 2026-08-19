import 'package:flutter/material.dart';
import 'splash.dart';

void main() {
  runApp(const MeuAppAgua());
}

class MeuAppAgua extends StatefulWidget {
  const MeuAppAgua({Key? key}) : super(key: key);

  @override
  State<MeuAppAgua> createState() => _MeuAppAguaState();
}

class _MeuAppAguaState extends State<MeuAppAgua> {
  final ValueNotifier<ThemeMode> _themeNotifier = ValueNotifier(ThemeMode.light);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: _themeNotifier,
      builder: (_, currentMode, __) {
        return MaterialApp(
          title: 'Controle de Água',
          debugShowCheckedModeBanner: false,
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
          themeMode: currentMode,
          home: SplashScreen(
            isDarkMode: currentMode == ThemeMode.dark,
            onThemeChanged: (bool isDark) {
              _themeNotifier.value = isDark ? ThemeMode.dark : ThemeMode.light;
            },
          ),
        );
      },
    );
  }
}