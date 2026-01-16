import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';


class ProfilePostTile extends StatelessWidget {
  final String name;
  final String profileImage;
  final String postImage;
  final String time;
  final String likes;
  final String comments;
  final String shares;

  // Optional callbacks for tapping
  final VoidCallback? onLike;
  final VoidCallback? onComment;
  final VoidCallback? onShare;

  const ProfilePostTile({
    super.key,
    required this.name,
    required this.profileImage,
    required this.postImage,
    required this.time,
    this.likes = "90K",
    this.comments = "40",
    this.shares = "10K",
    this.onLike,
    this.onComment,
    this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ───────── Header ─────────
        ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 8),
          leading: CircleAvatar(
            radius: 22,
            backgroundImage: AssetImage(profileImage),
          ),
          title: Row(
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              const SizedBox(width: 6),
              const Icon(Icons.verified, color: Colors.blue, size: 16),
            ],
          ),
          subtitle: Row(
            children: [
              Text(time),
              const SizedBox(width: 6),
              const FaIcon(FontAwesomeIcons.earth, size: 12),
            ],
          ),
          trailing: const Icon(Icons.more_horiz),
        ),

        // ───────── Post Image ─────────
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(
            postImage,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),

        const SizedBox(height: 8),

        // ───────── Like / Comment / Share counts ─────────
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const FaIcon(FontAwesomeIcons.thumbsUp,
                      color: Colors.blue, size: 14),
                  const SizedBox(width: 4),
                  Text(
                    "$likes Likes",
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    "$comments Comments",
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "$shares Shares",
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 8),

        // ───────── Action Buttons ─────────
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _actionButton(
                icon: FontAwesomeIcons.thumbsUp,
                label: "Like",
                onTap: onLike,
              ),
              _actionButton(
                icon: FontAwesomeIcons.comment,
                label: "Comment",
                onTap: onComment,
              ),
              _actionButton(
                icon: FontAwesomeIcons.share,
                label: "Share",
                onTap: onShare,
              ),
            ],
          ),
        ),

        const Divider(thickness: 1),
      ],
    );
  }

  // ───────── Reusable Action Button ─────────
  static Widget _actionButton({
    required IconData icon,
    required String label,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(5),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        child: Row(
          children: [
            FaIcon(icon, size: 16, color: Colors.grey.shade700),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: Colors.grey.shade700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}










     //Friend Request Tile..




class FriendRequestTile extends StatelessWidget {
  final String name;
  final String profileImage;
  final String mutualFriends;

  const FriendRequestTile({
    super.key,
    required this.name,
    required this.profileImage,
    required this.mutualFriends,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          radius: 22,
          backgroundImage: AssetImage(profileImage),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("$mutualFriends mutual friends"),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () => print("Accepted $name"),
              child: const Text("Confirm"),
            ),
            const SizedBox(width: 8),
            OutlinedButton(
              onPressed: () => print("Deleted $name"),
              child: const Text("Delete"),
            ),
          ],
        ),
      ),
    );
  }
}



