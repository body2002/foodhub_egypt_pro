import 'package:flutter/material.dart';
import 'package:foodhub_egypt_pro/core/constants/app_colors.dart';
import 'package:share_plus/share_plus.dart';

import '../../data/models/meal_model.dart';

class MealDetailsScreen extends StatefulWidget {
  final MealModel meal;

  const MealDetailsScreen({
    super.key,
    required this.meal,
  });

  @override
  State<MealDetailsScreen> createState() => _MealDetailsScreenState();
}

class _MealDetailsScreenState extends State<MealDetailsScreen> {
  bool isFavorite = false;

  void toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
    });
  }

  void shareMeal() {
    SharePlus.instance.share(
      ShareParams(
        text:
            "Check this meal: ${widget.meal.name}\n\n${widget.meal.instructions}",
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final meal = widget.meal;

    return Scaffold(
      backgroundColor: const Color(0xffF7F8FC),

      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [

          /// 🌟 HERO APP BAR
          SliverAppBar(
            expandedHeight: 350,
            pinned: true,
            stretch: true,
            backgroundColor: Colors.white,
            elevation: 0,

            leading: _circleButton(
              icon: Icons.arrow_back,
              onTap: () => Navigator.pop(context),
            ),

            actions: [
              _circleButton(
                icon: Icons.share,
                onTap: shareMeal,
              ),
              const SizedBox(width: 8),
              _circleButton(
                icon: isFavorite
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: isFavorite ? Colors.red : Colors.black,
                onTap: toggleFavorite,
              ),
              const SizedBox(width: 8),
            ],

            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [
                StretchMode.zoomBackground,
                StretchMode.blurBackground,
              ],

              background: Stack(
                fit: StackFit.expand,
                children: [

                  Hero(
                    tag: meal.image,
                    child: Image.network(
                      meal.image,
                      fit: BoxFit.cover,
                    ),
                  ),

                  /// ✅ FIXED (withOpacity → withValues)
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withValues(alpha: 0.7),
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.6),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 20,
                    left: 20,
                    right: 20,
                    child: Text(
                      meal.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// 📦 CONTENT
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      _InfoBox(icon: Icons.star, title: "Rating", value: "4.8"),
                      _InfoBox(icon: Icons.timer, title: "Time", value: "20 min"),
                      _InfoBox(icon: Icons.restaurant, title: "Type", value: "Food"),
                    ],
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    "Description",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),

                      /// ✅ FIXED
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 20,
                        ),
                      ],
                    ),

                    child: Text(
                      meal.instructions,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.6,
                        color: Colors.black87,
                      ),
                    ),
                  ),

                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ],
      ),

      /// 🔥 BOTTOM CTA
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            padding: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          onPressed: toggleFavorite,
          child: Text(
            isFavorite
                ? "Remove from Favorites 💔"
                : "Add to Favorites ❤️",
            style: const TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }

  /// 🔘 CIRCLE BUTTON
  Widget _circleButton({
    required IconData icon,
    required VoidCallback onTap,
    Color color = Colors.black,
  }) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: CircleAvatar(
        backgroundColor: Colors.white,
        child: IconButton(
          icon: Icon(icon, color: color),
          onPressed: onTap,
        ),
      ),
    );
  }
}

/// 📦 INFO BOX
class _InfoBox extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoBox({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),

        /// ✅ FIXED
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 15,
          )
        ],
      ),

      child: Column(
        children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(height: 6),
          Text(
            title,
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}