import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/levels_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode themeMode = ThemeMode.light;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trivia Game',
      debugShowCheckedModeBanner: false,
      showSemanticsDebugger: false,
      themeMode: themeMode,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.yellow),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.grey,
          brightness: Brightness.dark,
        ),
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(
              builder: (context) =>
                  HomeScreen(changeThemeMode: changeThemeMode),
            );

          case SettingsScreen.routeName:
            return MaterialPageRoute(
              builder: (context) =>
                  SettingsScreen(changeThemeMode: changeThemeMode),
            );

          case SelectLevelScreen.routeName:
            return MaterialPageRoute(
              builder: (context) => SelectLevelScreen(),
            );

          default:
            return MaterialPageRoute(
              builder: (context) => const Scaffold(
                body: Center(
                  child: Text("Route not found!"),
                ),
              ),
            );
        }
      },
    );
  }

  void changeThemeMode(bool isBright) {
    setState(() {
      isBright ? themeMode = ThemeMode.light : themeMode = ThemeMode.dark;
    });
  }
}
