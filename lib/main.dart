import 'package:flutter/material.dart';
import 'package:recepies_app/services/notification_service.dart';
import 'screens/categories_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  
_initializeNotificationsAsync();
    
  runApp(const RecipesApp());
}
void _initializeNotificationsAsync() async {
  try {
    await NotificationService.initialize();
  } catch (e) {
    print('App started, but notification setup failed: $e');
    print('App will work without notifications');
  }
}

class RecipesApp extends StatelessWidget {
  const RecipesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipes App',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromRGBO(232, 211, 250, 1),
          foregroundColor: Colors.white,
        ),
      ),
      home: const CategoryScreen(),
    );
  }
}