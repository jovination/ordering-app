import 'package:flutter/material.dart';
import 'package:ordering_app/theme/colors.dart';

class GridCards extends StatelessWidget {
  const GridCards({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> cards = [
      {"title": "Price", "icon": "assets/icons/price.png"},
      {"title": "Point", "icon": "assets/icons/location2.png"},
      {"title": "News", "icon": "assets/icons/news.png"},
      {"title": "Info", "icon": "assets/icons/info.png"},
    ];

    return SizedBox(
      height: 120, // Fixed height for the grid
      child: GridView.builder(
        itemCount: cards.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4, // 4 cards per row
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 84 / 90, // maintain Figma card ratio
        ),
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: AppColors.grayColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(cards[index]["icon"]!, width: 40, height: 40),
                const SizedBox(height: 8),
                Text(
                  cards[index]["title"]!,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
