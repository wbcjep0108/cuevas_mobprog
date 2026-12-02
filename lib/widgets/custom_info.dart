// lib/widgets/custom_info.dart
import 'package:flutter/material.dart';
import '../constants.dart';
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
  });

  final String name; // label, like "Works"
  final String post; // main line
  final String description; // small detail
  final String? avatarImage;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: avatarImage == null || avatarImage!.trim().isEmpty
          ? null
          : ClipOval(
              child: AppImage(
                path: avatarImage,
                width: 40,
                height: 40,
                fallbackIcon: Icons.person,
              ),
            ),
      title: CustomText(
        text: post,
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: fbDarkPrimary,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(text: name, fontSize: 12, color: Colors.grey),
          CustomText(text: description, fontSize: 14, color: Colors.black87),
        ],
      ),
    );
  }
}