import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/custom_text.dart';
import 'newsfeed_screen.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<Map<String, String>> _notifications = [
    {'name': 'Jennifer Cuevas', 'post': 'Kamusta', 'description': 'Liked your post', 'avatar': 'assets/images/batman.jpg'},
    {'name': 'Blossom Cuevas', 'post': 'Holiday kickoff', 'description': 'Commented on your post', 'avatar': 'assets/images/blossom.png'},
    {'name': 'Coco', 'post': 'Study group', 'description': 'Shared your post', 'avatar': 'assets/images/coco.jpg'},
    {'name': 'Kuromi Cuevas', 'post': 'Lab Activity 2', 'description': 'Liked your post', 'avatar': 'assets/images/kuromi.jpg'},
    {'name': 'Chogs', 'post': 'Flutter tips', 'description': 'Commented on your post', 'avatar': 'assets/images/capt.jpg'},
    {'name': 'Pumpkin', 'post': 'Weekend plans', 'description': 'Liked your post', 'avatar': 'assets/images/pumpkin.jpg'},
    {'name': 'Yhvhan Suba', 'post': 'Campus life', 'description': 'Shared your post', 'avatar': 'assets/images/iron_man.jpg'},
    {'name': 'Kyle Zoleta', 'post': 'Coding night', 'description': 'Liked your post', 'avatar': 'assets/images/kuromi1.jpg'},
    {'name': 'Mark Delacruz', 'post': 'New phone', 'description': 'Commented on your post', 'avatar': 'assets/images/peppa.jpg'},
    {'name': 'Harry Lagto', 'post': 'Group project', 'description': 'Liked your post', 'avatar': 'assets/images/pumpkin1.png'},
    {'name': 'Joseph Lontoc', 'post': 'Throwback photo', 'description': 'Shared your post', 'avatar': 'assets/images/thug.jpg'},
    {'name': 'Leo Bautista', 'post': 'Exam week', 'description': 'Liked your post', 'avatar': 'assets/images/batman.jpg'},
    {'name': 'Nina Cruz', 'post': 'Coffee run', 'description': 'Commented on your post', 'avatar': 'assets/images/capt.jpg'},
    {'name': 'Gab Flores', 'post': 'Hackathon', 'description': 'Liked your post', 'avatar': 'assets/images/iron_man.jpg'},
    {'name': 'Trixie Aquino', 'post': 'Sunset view', 'description': 'Liked your post', 'avatar': 'assets/images/kuromi1.jpg'},
    {'name': 'Dan Villanueva', 'post': 'Bug fixed', 'description': 'Commented on your post', 'avatar': 'assets/images/peppa.jpg'},
    {'name': 'Piolo Pascual', 'post': 'Movie night', 'description': 'Shared your post', 'avatar': 'assets/images/pumpkin1.png'},
    {'name': 'Rico Castillo', 'post': 'Finals done', 'description': 'Liked your post', 'avatar': 'assets/images/thug.jpg'},
    {'name': 'Mara Soriano', 'post': 'Beach trip', 'description': 'Commented on your post', 'avatar': 'assets/images/batman.jpg'},
    {'name': 'Jed Ocampo', 'post': 'Semester break', 'description': 'Liked your post', 'avatar': 'assets/images/capt.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: _notifications.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final item = _notifications[index];
        final matchingPost = posts.cast<Post?>().firstWhere(
          (post) => post!.userName.toLowerCase() == item['name']!.toLowerCase(),
          orElse: () => null,
        );
        final avatarPath = matchingPost?.profileImage ?? item['avatar'];
        return ListTile(
          leading: ClipOval(
            child: AppImage(
              path: avatarPath,
              width: 44,
              height: 44,
              fallbackIcon: Icons.person,
            ),
          ),
          title: CustomText(
            text: item['name']!,
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: fbDarkPrimary,
          ),
          subtitle: CustomText(
            text: '${item['description']!} - ${item['post']!}',
            fontSize: 13,
            color: Colors.black87,
          ),
        );
      },
    );
  }
}
