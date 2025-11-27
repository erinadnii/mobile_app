import 'package:flutter/material.dart';
import 'package:meal_app/models/meal.dart';
import 'package:meal_app/screens/categories.dart';
import 'package:meal_app/screens/meals.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  int _selectedPageIndex = 0;

  final List<Meal> _favoriteMeals = [];

  void _toggleFavorite(Meal meal) {
    setState(() {
      final exists = _favoriteMeals.any((m) => m.id == meal.id);

      if (exists) {
        _favoriteMeals.removeWhere((m) => m.id == meal.id);
      } else {
        _favoriteMeals.add(meal);
      }
    });
  }

  bool _isFavorite(Meal meal) {
    return _favoriteMeals.any((m) => m.id == meal.id);
  }

  @override
  Widget build(BuildContext context) {
    late Widget activePage;

    if (_selectedPageIndex == 0) {
      activePage = CategoriesScreen(
        onSelectCategory: (String title, List<Meal> meals) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (ctx) => MealsScreen(
                title: title,
                meals: meals,
                onToggleFavorite: _toggleFavorite,
                isFavorite: _isFavorite,
              ),
            ),
          );
        },
      );
    }

    else {
      activePage = MealsScreen(
        title: "Your Favorites",
        meals: _favoriteMeals,
        onToggleFavorite: _toggleFavorite,
        isFavorite: _isFavorite,
      );
    }

    return Scaffold(
      
      body: activePage,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedPageIndex,
        onTap: (index) {
          setState(() {
            _selectedPageIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: "Categories",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star),
            label: "Favorites",
          ),
        ],
      ),
    );
  }
}
