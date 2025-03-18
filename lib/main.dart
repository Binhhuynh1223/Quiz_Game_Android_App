// lib/main.dart
import 'package:ct484_project/screens/auth_screen.dart';
import 'package:flutter/material.dart';
import 'services/pocketbase_service.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:ct484_project/providers/auth_manager.dart';
import 'screens/home_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/levels_screen.dart';
import 'screens/game_screen.dart';
import 'screens/achievements_screen.dart';

void main() async {
  PocketBaseService();
  await dotenv.load(fileName: ".env");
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
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => AuthManager(),
        ),
      ],
      child: MaterialApp(
        title: 'Trivia Game',
        debugShowCheckedModeBanner: false,
        themeMode: themeMode,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightBlue),
        ),
        darkTheme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.lightBlue,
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
            case LevelScreen.routeName:
              return MaterialPageRoute(
                builder: (context) => const LevelScreen(),
              );
            case SettingsScreen.routeName:
              return MaterialPageRoute(
                builder: (context) =>
                    SettingsScreen(changeThemeMode: changeThemeMode),
              );
            case GameScreen.routeName:
              final category = settings.arguments as String;
              return MaterialPageRoute(
                builder: (context) => GameScreen(category: category),
              );
            case AchievementsScreen.routeName:
              return MaterialPageRoute(
                builder: (context) => const AchievementsScreen(),
              );
            case '/auth':
              return MaterialPageRoute(
                builder: (context) => AuthScreen(),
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
      ),
    );
  }

  void changeThemeMode(bool isBright) {
    setState(() {
      isBright ? themeMode = ThemeMode.light : themeMode = ThemeMode.dark;
    });
  }
}
