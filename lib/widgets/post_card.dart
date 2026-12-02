// lib/widgets/post_card.dart
import 'package:flutter/material.dart';
import '../constants.dart';
import 'custom_text.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.avatarImage,
    this.imagePath,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? avatarImage;
  final String? imagePath; // optional photo inside the post

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipOval(
                  child: AppImage(
                    path: avatarImage,
                    width: 40,
                    height: 40,
                    fallbackIcon: Icons.person,
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: fbDarkPrimary,
                    ),
                    CustomText(
                      text: date,
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            CustomText(
              text: postContent,
              fontSize: 14,
              color: Colors.black87,
            ),
            if (imagePath != null && imagePath!.isNotEmpty) ...[
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: AppImage(
                  path: imagePath,
                  width: double.infinity,
                  height: 180,
                ),
              ),
            ],
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.thumb_up_alt_outlined,
                  size: 16,
                  color: fbDarkPrimary,
                ),
                const SizedBox(width: 4),
                CustomText(
                  text: '$numOfLikes likes',
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}