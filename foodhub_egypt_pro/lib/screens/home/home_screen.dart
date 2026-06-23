import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/meal_provider.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/meal_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = "All";

  @override
  void initState() {
    super.initState();

    /// ✅ FIX: safe context usage
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context.read<MealProvider>().fetchMeals();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MealProvider>();

    return Scaffold(
      backgroundColor: Colors.grey.shade50,

      /// 🌟 APP BAR
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "FoodHub Egypt 🍔",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.black,
              ),
            ),
            Text(
              "Discover tasty meals",
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        actions: const [
          Icon(Icons.search, color: Colors.black87),
          SizedBox(width: 12),
        ],
      ),

      body: _buildBody(provider),
    );
  }

  Widget _buildBody(MealProvider provider) {
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.error != null) {
      return Center(child: Text(provider.error!));
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🌟 BANNER
          Container(
            margin: const EdgeInsets.all(12),
            height: 160,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: const DecorationImage(
                image: NetworkImage(
                  "https://images.unsplash.com/photo-1600891964092-4316c288032e",
                ),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),

                /// ✅ FIX: withOpacity deprecated
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withValues(alpha: 0.6),
                    Colors.transparent,
                  ],
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: const Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  "Find your favorite meals 🍔",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              "Categories",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 10),

          SizedBox(
            height: 55,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                CategoryChip(
                  label: "All",
                  isSelected: selectedCategory == "All",
                  onTap: () {
                    setState(() => selectedCategory = "All");
                  },
                ),
                CategoryChip(
                  label: "Burger",
                  isSelected: selectedCategory == "Burger",
                  onTap: () {
                    setState(() => selectedCategory = "Burger");
                  },
                ),
                CategoryChip(
                  label: "Pizza",
                  isSelected: selectedCategory == "Pizza",
                  onTap: () {
                    setState(() => selectedCategory = "Pizza");
                  },
                ),
                CategoryChip(
                  label: "Pasta",
                  isSelected: selectedCategory == "Pasta",
                  onTap: () {
                    setState(() => selectedCategory = "Pasta");
                  },
                ),
                CategoryChip(
                  label: "Chicken",
                  isSelected: selectedCategory == "Chicken",
                  onTap: () {
                    setState(() => selectedCategory = "Chicken");
                  },
                ),
                CategoryChip(
                  label: "Seafood",
                  isSelected: selectedCategory == "Seafood",
                  onTap: () {
                    setState(() => selectedCategory = "Seafood");
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              "Popular Meals",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 10),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(12),
            itemCount: provider.meals.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: MediaQuery.of(context).size.width > 1000
                  ? 5
                  : MediaQuery.of(context).size.width > 700
                      ? 3
                      : 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 0.72,
            ),
            itemBuilder: (context, index) {
              return MealCard(meal: provider.meals[index]);
            },
          ),
        ],
      ),
    );
  }
}