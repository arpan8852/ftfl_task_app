import 'package:flutter/material.dart';
import 'package:ftfl_task_app/presentation/model/user_info_model.dart';

class CustomBasicDetailCard extends StatelessWidget {
  final UserInfoModel user;

  const CustomBasicDetailCard({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {
        "icon": Icons.cake_outlined,
        "title": "Age",
        "value": "${user.dob.age} years old",
      },
      {
        "icon": Icons.height,
        "title": "Height",
        "value": "5'8\" (173 cm)",
      },
      {
        "icon": Icons.location_on_outlined,
        "title": "Lives in",
        "value": user.location.city,
        "subtitle": user.location.country,
      },
      {
        "icon": Icons.favorite_border,
        "title": "Love Language",
        "value": "Words of affirmation",
      },
      {
        "icon": Icons.temple_hindu,
        "title": "Religion",
        "value": "Hindu",
      },
      {
        "icon": Icons.people_outline,
        "title": "Interested In",
        "value": "Women • Dating",
      },
      {
        "icon": Icons.sunny,
        "title": "Zodiac",
        "value": "Scorpio",
        "subtitle": "Loyal • Passionate • Intuitive",
      },
      {
        "icon": Icons.translate,
        "title": "Mother Tongue",
        "value": "English",
      },
      {
        "icon": Icons.phone_outlined,
        "title": "Communication Style",
        "value": "Phone calls over texts",
      },
    ];

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: List.generate(
          items.length,
          (index) {
            final item = items[index];

            return Column(
              children: [
                ListTile(
                  leading: Icon(
                    item["icon"],
                    color: Colors.pink,
                  ),
                  title: Text(item["title"]),
                  subtitle: item["subtitle"] != null
                      ? Text(item["subtitle"])
                      : null,
                  trailing: Text(
                    item["value"],
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (index != items.length - 1)
                  const Divider(height: 1),
              ],
            );
          },
        ),
      ),
    );
  }
}