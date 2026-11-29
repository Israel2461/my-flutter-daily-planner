import 'package:my_daily_planner/screens/intro_screen.dart';
import 'package:my_daily_planner/screens/tasks_page.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async{
  await Hive.initFlutter("hive_box");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Daily Planner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2B4ACB),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF1E2B4D),
      ),
      initialRoute: 'intro',
       routes: {
        'intro': (context) => IntroPage(),
         'tasks':(context) => TasksPage(),
       },
    );
  }
}