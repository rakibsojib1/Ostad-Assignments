import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:ostadlivetest/model/recipe_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final String jsonData = '''
  [
    {"id": 1, "title": "Chicken Biryani", "description": "Aromatic basmati rice cooked with spiced chicken.", "calories": 550},
    {"id": 2, "title": "Beef Curry", "description": "Slow-cooked beef in a rich curry gravy.", "calories": 620},
    {"id": 3, "title": "Vegetable Khichuri", "description": "Rice and lentils cooked with mixed vegetables.", "calories": 400},
    {"id": 4, "title": "Pasta Alfredo", "description": "Creamy white sauce pasta with parmesan cheese.", "calories": 480},
    {"id": 5, "title": "Grilled Sandwich", "description": "Toasted sandwich filled with cheese and vegetables.", "calories": 310},
    {"id": 6, "title": "Chicken Fry", "description": "Crispy deep-fried chicken with spices.", "calories": 530},
    {"id": 7, "title": "Egg Curry", "description": "Boiled eggs cooked in masala gravy.", "calories": 450},
    {"id": 8, "title": "Fruit Salad", "description": "Mixed seasonal fruits served chilled.", "calories": 250},
    {"id": 9, "title": "Fried Rice", "description": "Rice fried with vegetables, egg, and soy sauce.", "calories": 500},
    {"id": 10, "title": "Mango Lassi", "description": "Sweet yogurt drink blended with ripe mango.", "calories": 300}
  ]
  ''';

  late List<ListOfFoodRecipes> recipes;

  @override
  void initState() {
    super.initState();
    _parseJson();
  }

  void _parseJson() {
    final List<dynamic> parsedJson = jsonDecode(jsonData);
    recipes = parsedJson
        .map((item) => ListOfFoodRecipes.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Recipes'),
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.deepOrange,
                child: Text(
                  '${recipe.calories}',
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
              title: Text(
                recipe.title ?? '',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(recipe.description ?? ''),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Selected: ${recipe.title}')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
