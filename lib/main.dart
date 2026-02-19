import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:spra/provider/languageprovider.dart';
import 'package:spra/provider/loginprovider.dart';
import 'package:spra/provider/newdateforprofiieprovider.dart';
import 'package:spra/provider/profilescreenprovider.dart';
import 'package:spra/provider/safedateprovider.dart';
import 'package:spra/provider/submitdatprovider.dart';
import 'package:spra/splashmothod/splashscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();

  static _MyAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>();
}

class _MyAppState extends State<MyApp> {

  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light
              ? ThemeMode.dark
              : ThemeMode.light;
    });
  }

  void toggleThemeFromSettings() {
    _toggleTheme();
  }

  @override
  Widget build(BuildContext context) {

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Loginprovider()),
        ChangeNotifierProvider(create: (_) => Submitdatprovider()),
        ChangeNotifierProvider(create: (_) => Safedateprovider()),
        ChangeNotifierProvider(create: (_) => Newdateforprofiieprovider()),
        ChangeNotifierProvider(create: (_) => Profilescreenprovider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
      ],

      child: Consumer<LanguageProvider>(
        builder: (context, languageProvider, child) {

          return MaterialApp(
            debugShowCheckedModeBanner: false,

            locale: languageProvider.locale,

            supportedLocales: const [
              Locale('en'),
              Locale('hi'),
            ],

            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],

            title: 'Flutter Demo',

            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.brown,
                brightness: Brightness.light,
              ),
            ),

            darkTheme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.brown,
                brightness: Brightness.dark,
              ),
            ),

            themeMode: _themeMode,

            home: Splashscreen(),
          );
        },
      ),
    );
  }
}
