import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:ftfl_task_app/presentation/model/user_info_model.dart';

class CustomUsercard extends StatelessWidget {
  final UserInfoModel userInfoModel;
  const CustomUsercard({super.key, required this.userInfoModel});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(20),
      child: Stack(

        children: [
           Positioned.fill(
            child: CachedNetworkImage(
              imageUrl: userInfoModel.picture.large,
              fit: BoxFit.cover,
            
              placeholder: (context, url) {
                return const Center(child: CircularProgressIndicator());
              },
            
              errorWidget: (context, url, error) {
                return const Center(child: Icon(Icons.person, size: 80));
              },
            ),
          ),
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.transparent,
                  Colors.black.withValues(alpha: .7),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsetsGeometry.all(20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: 30,
                        width: 30,
                        decoration: const BoxDecoration(shape: BoxShape.circle),
                        child: const Center(child: Icon(Icons.replay)),
                      ),
                      Container(
                        height: 30,
                        width: 30,
                        decoration: const BoxDecoration(shape: BoxShape.circle),
                        child: const Center(child: Icon(Icons.more_vert)),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      _tagWidget(icon: Icons.favorite, text: "74% Match"),
                      const SizedBox(width: 8),

                      _tagWidget(icon: Icons.verified, text: "98% Trust"),
                    ],
                  ),

                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${userInfoModel.name.first} ${userInfoModel.name.last}, ${userInfoModel.dob.age}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: Colors.white,
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          '${userInfoModel.location.city}, ${userInfoModel.location.country}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),
                  const Row(
                    children: [
                      const Icon(
                        Icons.checkroom,
                        color: Colors.white,
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Fashion Designer',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  /// Phone
                  const Row(
                    children: [
                      Icon(
                        Icons.heart_broken_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                      SizedBox(width: 6),
                      Text(
                        "Serious relationship",
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tagWidget({required IconData icon, required String text}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: Colors.white),
          const SizedBox(width: 4),
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }
}
