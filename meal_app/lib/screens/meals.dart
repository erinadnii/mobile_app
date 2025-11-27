import 'package:flutter/material.dart';
import 'package:meal_app/models/meal.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({
    super.key,
    required this.title,
    required this.meals,
    required this.onToggleFavorite,
    required this.isFavorite,
  });

  final String title;
  final List<Meal> meals;
  final void Function(Meal meal) onToggleFavorite;
  final bool Function(Meal meal) isFavorite;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back),
                ),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall!
                      .copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          Expanded(
            child: meals.isEmpty
                ? Center(
                    child: Text(
                      "No foods available.",
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: meals.length,
                    itemBuilder: (ctx, index) {
                      final meal = meals[index];

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Card(
                            elevation: 5,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            clipBehavior: Clip.hardEdge,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.network(
                                  meal.imageUrl,
                                  width: double.infinity,
                                  height: 230,
                                  fit: BoxFit.cover,
                                ),

                                Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(Icons.timer, size: 18),
                                          const SizedBox(width: 6),
                                          Text(
                                            "${meal.duration} min",
                                            style: const TextStyle(
                                                color: Colors.black87),
                                          ),
                                        ],
                                      ),

                                      IconButton(
                                        onPressed: () =>
                                            onToggleFavorite(meal),
                                        icon: Icon(
                                          isFavorite(meal)
                                              ? Icons.star
                                              : Icons.star_border,
                                          color: Colors.orange,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 20),
                          Text(
                            "Ingredients",
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge!
                                .copyWith(
                                  color: Colors.pinkAccent,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 8),

                          ...meal.ingredients.map(
                            (item) => Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 4),
                              child: Text("• $item"),
                            ),
                          ),

                          const SizedBox(height: 20),

                          Text(
                            "Steps",
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge!
                                .copyWith(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 8),

                          ...meal.steps.asMap().entries.map(
                            (e) => Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 4),
                              child: Text("${e.key + 1}. ${e.value}"),
                            ),
                          ),

                          const SizedBox(height: 40),
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
