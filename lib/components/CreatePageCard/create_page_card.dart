import 'package:flutter/material.dart';

// ───────── Menu Header ─────────
// Widget menuHeader() {
//   return Row(
//     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//     children: [
//       const Text(
//         "Menu",
//         style: TextStyle(
//           fontSize: 28,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//       Row(
//         children: [
//           Container(
//             width: 50,
//             height: 50,
//             decoration: BoxDecoration(
//               color: Colors.grey.shade300,
//               shape: BoxShape.circle,
//             ),
//             child: IconButton(
//               onPressed: () {
//                 // handle search icon tap
//               },
//               icon: const Icon(Icons.search),
//               iconSize: 28,
//               color: Colors.black87,
//             ),
//           ),
//           const SizedBox(width: 10),
//           Container(
//             width: 50,
//             height: 50,
//             decoration: BoxDecoration(
//               color: Colors.grey.shade300,
//               shape: BoxShape.circle,
//             ),
//             child: IconButton(
//               onPressed: () {
//                 // handle settings icon tap
//               },
//               icon: const Icon(Icons.settings),
//               iconSize: 24,
//               color: Colors.black87,
//             ),
//           ),
//         ],
//       ),
//     ],
//   );
// }
//
// // ───────── Create Page Card ─────────
// Widget createPageCard() {
//   return Container(
//     padding: const EdgeInsets.all(12),
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(12),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.grey.withOpacity(0.3),
//           blurRadius: 4,
//           offset: const Offset(0, 2),
//         ),
//       ],
//     ),
//     child: Column(
//       children: [
//         // ───── Profile Row ─────
//         Row(
//           children: [
//             Stack(
//               clipBehavior: Clip.none,
//               children: [
//                 const CircleAvatar(
//                   radius: 22,
//                   backgroundImage: AssetImage(
//                     'assets/images/mahad.jpg', // your profile image
//                   ),
//                 ),
//                 Positioned(
//                   bottom: -2,
//                   right: -2,
//                   child: Container(
//                     width: 18,
//                     height: 18,
//                     decoration: const BoxDecoration(
//                       color: Colors.blue,
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(Icons.add, color: Colors.white, size: 12),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Text(
//                 "Your Name",
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//             const Icon(Icons.keyboard_arrow_down, color: Colors.black54),
//           ],
//         ),
//
//         const SizedBox(height: 12),
//         const Divider(height: 1, thickness: 1, color: Colors.grey),
//         const SizedBox(height: 12),
//
//         // ───── Create Page Row ─────
//         InkWell(
//           onTap: () {
//             // handle create page tap
//           },
//           child: Row(
//             children: [
//               Container(
//                 width: 36,
//                 height: 36,
//                 decoration: const BoxDecoration(
//                   color: Colors.blue,
//                   shape: BoxShape.circle,
//                 ),
//                 child: const Icon(Icons.add, color: Colors.white, size: 20),
//               ),
//               const SizedBox(width: 12),
//               const Text(
//                 "Create Facebook Page",
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     ),
//   );
// }

import 'package:flutter/material.dart';

// ───────── Menu Header ─────────
Widget menuHeader() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      const Text(
        "Menu",
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
      ),
      Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(Icons.search),
              iconSize: 28,
              color: Colors.black87,
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(Icons.settings),
              iconSize: 24,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    ],
  );
}

// ───────── Create Page Card ─────────
Widget createPageCard() {
  return Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.3),
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Column(
      children: [
        Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                const CircleAvatar(
                  radius: 22,
                  backgroundImage: AssetImage(
                    'assets/images/mahad.jpg', // your profile image
                  ),
                ),
                Positioned(
                  bottom: -2,
                  right: -2,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                "Your Name",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const Icon(Icons.keyboard_arrow_down, color: Colors.black54),
          ],
        ),
        const SizedBox(height: 12),
        const Divider(height: 1, thickness: 1, color: Colors.grey),
        const SizedBox(height: 12),
        InkWell(
          onTap: () {},
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              const Text(
                "Create Facebook Page",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

// ───────── Menu Tile ─────────
class MenuTile extends StatelessWidget {
  final IconData icon;
  final String title;

  const MenuTile({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, size: 26),
          const SizedBox(width: 14),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ───────── Extra Buttons (See More, Help & Support, Settings & Privacy) ─────────
Widget extraMenuButtons() {
  return Column(
    children: [
      const SizedBox(height: 16),
      ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey.shade300,
          foregroundColor: Colors.black,
          minimumSize: const Size(double.infinity, 45),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: const Text(
          "See More",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      const SizedBox(height: 40),
      ListTile(
        contentPadding: EdgeInsets.zero,
        leading: const Icon(Icons.help_outline),
        title: const Text(
          "Help & Support",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        trailing: const Icon(Icons.keyboard_arrow_down),
        onTap: () {},
      ),
      const SizedBox(height: 1),
      ListTile(
        contentPadding: EdgeInsets.zero,
        leading: const Icon(Icons.settings),
        title: const Text(
          "Settings & Privacy",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        trailing: const Icon(Icons.keyboard_arrow_down),
        onTap: () {},
      ),
    ],
  );
}





class NotificationItem {
  final String avatar;
  final String userName;
  final String text;
  final String time;
  final IconData? icon;
  final String? postImage;

  NotificationItem({
    required this.avatar,
    required this.userName,
    required this.text,
    required this.time,
    this.icon,
    this.postImage,
  });
}

List<NotificationItem> notifications = [
  NotificationItem(
    avatar: 'assets/images/download (7).jpg',
    userName: "Alan Walker",
    text: "liked your post",
    time: "2h ago",
    icon: Icons.thumb_up,
    postImage: 'assets/images/download (8).jpg',
  ),
  NotificationItem(
    avatar: 'assets/images/download (12).jpg',
    userName: "Sabrina Carpenter",
    text: "commented on your photo",
    time: "3h ago",
    icon: Icons.comment,
    postImage: 'assets/images/download (9).jpg',
  ),
  NotificationItem(
    avatar: 'assets/images/download (11).jpg',
    userName: "Beniditch CumberBatch",
    text: "sent you a friend request",
    time: "5h ago",
    icon: Icons.person_add,
  ),
  NotificationItem(
    avatar: 'assets/images/download (10).jpg',
    userName: "Fariha Evcen",
    text: "reacted to your story",
    time: "7h ago",
    icon: Icons.favorite,
  ),
];
