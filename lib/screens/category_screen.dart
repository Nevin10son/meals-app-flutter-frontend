import 'package:flutter/material.dart';
import 'package:mealz_app/data/dummy_data.dart';
import 'package:mealz_app/models/category.dart';
import 'package:mealz_app/models/meals.dart';
import 'package:mealz_app/screens/meals_screen.dart';
import 'package:mealz_app/widgets/category_grid_items.dart';

class CategoryScreen extends StatelessWidget{
  const CategoryScreen({super.key,required this.onToggleFavorite, required this.availableMeals});

  final void Function(Meal meals) onToggleFavorite;
  final List<Meal> availableMeals;

  void _selectCategory(BuildContext context,Category category){
    final filteredMeal = availableMeals.where((meal) => meal.categories.contains(category.id)).toList();
    Navigator.of(context).push(MaterialPageRoute(builder: (ctx) => MealsScreen(title: category.title, meals: filteredMeal, onToggleFavorite: onToggleFavorite, )));
  }

  @override
  Widget build(BuildContext context) {
    return GridView(
      padding: const EdgeInsets.all(24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 3 / 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
      ),
      children: [
        // availableCategories.map((category) => CategoryGridItem(category: category)).toList()
        for (final category in availableCategories)
          CategoryGridItems(
            category: category,
            onSelectCategory: () {
              _selectCategory(context, category);
            },
            
          )
      ],
    );
  }
}