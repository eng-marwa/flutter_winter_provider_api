import 'package:flutter/material.dart';
import 'package:flutter_winter_provider_api/home.dart';
import 'package:flutter_winter_provider_api/provider/recipe_provider.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ChangeNotifierProvider(
        create: (context) => RecipeProvider(),
        child: MyHomePage(),
      ),
    );
  }
}
