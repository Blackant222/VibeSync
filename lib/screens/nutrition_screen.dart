
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/meal.dart';
import '../providers/nutrition_provider.dart';

class NutritionScreen extends StatefulWidget {
  const NutritionScreen({super.key});

  @override
  State<NutritionScreen> createState() => _NutritionScreenState();
}

class _NutritionScreenState extends State<NutritionScreen> {
  final TextEditingController _mealNameController = TextEditingController();
  final TextEditingController _caloriesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nutrition Tracker'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _mealNameController,
              decoration: const InputDecoration(
                labelText: 'Meal Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _caloriesController,
              decoration: const InputDecoration(
                labelText: 'Calories',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final mealName = _mealNameController.text;
                final calories = int.tryParse(_caloriesController.text) ?? 0;

                if (mealName.isNotEmpty && calories > 0) {
                  final meal = Meal(
                    name: mealName,
                    calories: calories,
                    timestamp: DateTime.now(),
                  );

                  Provider.of<NutritionProvider>(context, listen: false)
                      .addMeal(meal);
                  _mealNameController.clear();
                  _caloriesController.clear();
                }
              },
              child: const Text('Log Meal'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Consumer<NutritionProvider>(
                builder: (context, nutritionProvider, child) {
                  return ListView.builder(
                    itemCount: nutritionProvider.meals.length,
                    itemBuilder: (context, index) {
                      final meal = nutritionProvider.meals[index];
                      return ListTile(
                        leading: const Icon(Icons.fastfood),
                        title: Text(meal.name),
                        subtitle: Text('${meal.calories} calories'),
                        trailing: Text(meal.timestamp.toString()),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
