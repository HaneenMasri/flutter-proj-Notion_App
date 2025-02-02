import 'package:flutter/material.dart';
import 'package:flutter_application_1/home/app_state.dart';
import 'package:provider/provider.dart';
import 'homePage.dart';
import 'templatesPage.dart';
import 'settingsPage.dart';

void main() { 
  runApp(
    ChangeNotifierProvider(
      create: (context) => AppState(),
      child: const MyApp()
      )
    );
  } 

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(  
      theme: ThemeData(
      ),
      initialRoute: '/home',
      routes: {
        '/home': (context) => Home(),
        '/templates': (context) => Templates(),
        '/settings': (context) => Settings(),
      },
    );
  }
}
