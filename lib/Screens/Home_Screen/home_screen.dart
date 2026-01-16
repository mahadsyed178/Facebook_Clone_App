import 'package:facebook_clone/Screens/Home_Screen/Search_Screen/Search_Screen.dart';
import 'package:facebook_clone/Screens/MessageScreen/Message_Screen.dart';
import 'package:facebook_clone/Screens/Multipe_Screen/Multiple_Screen.dart';
import 'package:facebook_clone/components/AddorRemoveFriend/Add_or_Remove.dart';
import 'package:facebook_clone/components/profile_post_Tile.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../components/CreatePageCard/create_page_card.dart';
import '../../components/MenuComponents/Menu_Components.dart' hide MenuTile;
import '../../components/Pictures/Videos_Picture.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      initialIndex: 1,
      child: Scaffold(
        appBar: AppBar(
          bottom: const TabBar(
            indicatorColor: Colors.blue,
            indicatorWeight: 3,
            labelColor: Colors.blue,
            tabs: [
              Tab(icon: FaIcon(FontAwesomeIcons.home)),
              Tab(icon: FaIcon(FontAwesomeIcons.clapperboard)),
              Tab(icon: FaIcon(FontAwesomeIcons.peopleGroup)),
              Tab(icon: FaIcon(FontAwesomeIcons.bell)),
              Tab(icon: FaIcon(FontAwesomeIcons.ellipsisVertical)),
            ],
          ),
          leadingWidth: 50,
          shadowColor: Colors.blueAccent,
          title: const Text(
            "facebook",
            style: TextStyle(
              color: Colors.blue,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.all(6.0),
              child: Container(
                width: 40,
                decoration: const BoxDecoration(
                  color: Colors.black87,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MultipleScreen(),
                        ),
                      );
                    },
                    icon: const FaIcon(
                      FontAwesomeIcons.add,
                      color: Colors.white,
                      size: 17,
                    ),
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(6.0),
              child: Container(
                width: 45,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SearchScreen()),
                    );
                  },
                  icon: const FaIcon(
                    FontAwesomeIcons.magnifyingGlass,
                    color: Colors.black87,
                    size: 22,
                  ),
                ),
              ),
            ),

            // 🔴 Messenger icon (ONLY ADDITION)
            Padding(
              padding: const EdgeInsets.all(6.0),
              child: Stack(
                children: [
                  Container(
                    width: 45,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MessageScreen(),
                          ),
                        );
                      },
                      icon: const FaIcon(
                        FontAwesomeIcons.facebookMessenger,
                        color: Colors.black87,
                        size: 27,
                      ),
                    ),
                  ),
                  Positioned(
                    right: 4,
                    top: 1,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 18,
                        minHeight: 18,
                      ),
                      child: const Center(
                        child: Text(
                          '3',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        body: TabBarView(
          children: [
            // ───────── Home Feed ─────────
            ListView(
              padding: const EdgeInsets.only(bottom: 16),
              children: [
                const SizedBox(height: 12),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.grey.shade300,
                        backgroundImage: const AssetImage(
                          'assets/images/c94987157876623c19cfbc55c9443cf581-john-wick.rhorizontal.w700.webp',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          decoration: InputDecoration(
                            hintText: "What's on your Mind..",
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 16,
                            ),
                            filled: true,
                            fillColor: Colors.grey.shade200,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const FaIcon(FontAwesomeIcons.images),
                        color: const Color.fromRGBO(23, 34, 32, 48),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),
                const Divider(thickness: 5, color: Colors.grey),

                SizedBox(
                  height: 220,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return storyItem(isFirst: index == 0);
                    },
                  ),
                ),

                const Divider(thickness: 12.5, color: Colors.grey),

                // ───────── POSTS (UNCHANGED) ─────────
                ProfilePostTile(
                  name: "Tuaha Ibn Jalil",
                  profileImage: 'assets/images/download.webp',
                  postImage: 'assets/images/download (8).jpg',
                  time: '1h ago',
                  likes: "90K",
                  comments: "40",
                  shares: "10K",
                  onLike: () => print("Liked Tuaha's post!"),
                  onComment: () => print("Comment on Tuaha's post!"),
                  onShare: () => print("Share Tuaha's post!"),
                ),
                ProfilePostTile(
                  name: "Alan Walker",
                  profileImage: 'assets/images/download (7).jpg',
                  postImage: 'assets/images/download (8).jpg',
                  time: '2h ago',
                  likes: "50K",
                  comments: "30",
                  shares: "5K",
                  onLike: () => print("Liked Alan's post!"),
                  onComment: () => print("Comment on Alan's post!"),
                  onShare: () => print("Share Alan's post!"),
                ),
                ProfilePostTile(
                  name: "Sabrina Carpenter",
                  profileImage:
                      'assets/images/Sabrina-Carpenter-charity-record.webp',
                  postImage: 'assets/images/download (8).jpg',
                  time: '1h ago',
                  likes: "120K",
                  comments: "60",
                  shares: "15K",
                  onLike: () => print("Liked Sabrina's post!"),
                  onComment: () => print("Comment on Sabrina's post!"),
                  onShare: () => print("Share Sabrina's post!"),
                ),
                ProfilePostTile(
                  name: "Johnny Deb",
                  profileImage: 'assets/images/download (9).jpg',
                  postImage: 'assets/images/download (8).jpg',
                  time: '4h ago',
                  likes: "20K",
                  comments: "10",
                  shares: "3K",
                  onLike: () => print("Liked Johnny's post!"),
                  onComment: () => print("Comment on Johnny's post!"),
                  onShare: () => print("Share Johnny's post!"),
                ),
                ProfilePostTile(
                  name: "Fariha Evcen",
                  profileImage: 'assets/images/images (2).jpg',
                  postImage: 'assets/images/download (8).jpg',
                  time: '7h ago',
                  likes: "35K",
                  comments: "25",
                  shares: "8K",
                  onLike: () => print("Liked Fariha's post!"),
                  onComment: () => print("Comment on Fariha's post!"),
                  onShare: () => print("Share Fariha's post!"),
                ),
                ProfilePostTile(
                  name: "Abu Saad",
                  profileImage: 'assets/images/download (10).jpg',
                  postImage: 'assets/images/download (8).jpg',
                  time: '8h ago',
                  likes: "10K",
                  comments: "5",
                  shares: "1K",
                  onLike: () => print("Liked Abu's post!"),
                  onComment: () => print("Comment on Abu's post!"),
                  onShare: () => print("Share Abu's post!"),
                ),
                ProfilePostTile(
                  name: "Sahil Adeem",
                  profileImage: 'assets/images/download (11).jpg',
                  postImage: 'assets/images/download (8).jpg',
                  time: '3h ago',
                  likes: "75K",
                  comments: "35",
                  shares: "12K",
                  onLike: () => print("Liked Sahil's post!"),
                  onComment: () => print("Comment on Sahil's post!"),
                  onShare: () => print("Share Sahil's post!"),
                ),
              ],
            ),

            SingleChildScrollView(
              child: VideosPicture(
                images: [
                  'assets/images/images (4).jpg',
                  'assets/images/images (5).jpg',
                  'assets/images/images (7).jpg',
                  'assets/images/images (8).jpg',
                  'assets/images/images (9).jpg',
                  'assets/images/images (10).jpg',
                  'assets/images/images (11).jpg',
                  'assets/images/images (12).jpg',
                ],
              ),
            ),

            ListView(
              shrinkWrap: true,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Friends",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    MaterialButton(
                      shape: CircleBorder(),
                      color: Colors.grey.shade300,
                      onPressed: () {},
                      child: FaIcon(FontAwesomeIcons.search),
                    ),
                  ],
                ),
                Row(
                  children: [
                    MaterialButton(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(23),
                      ),
                      color: Colors.grey.shade200,
                      onPressed: () {},
                      child: Row(
                        children: [
                          // 🟢 Online dot
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 6),
                          Text("20 Online"),
                        ],
                      ),
                    ),

                    const SizedBox(width: 20),

                    MaterialButton(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(23),
                      ),
                      color: Colors.grey.shade200,
                      onPressed: () {},
                      child: Text("Your Friend"),
                    ),

                    const SizedBox(width: 20),

                    MaterialButton(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(23),
                      ),
                      color: Colors.grey.shade200,
                      onPressed: () {},
                      child: Text("Suggestions"),
                    ),
                  ],
                ),

                const Divider(thickness: 6),
                const Text(
                  "People You May Know",
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                AddOrRemove(),
              ],
            ),
            // const Center(child: Text("Groups")),
            // const Center(child: Text("Notifications")),


        ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // 🔹 Top Notification Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Notifications",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Icon(Icons.more_vert, color: Colors.black87),
              ],
            ),

            const SizedBox(height: 16),

            // 🔹 Sample notification card
            ...notifications.map((notification) {
              return Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            CircleAvatar(
                              radius: 25,
                              backgroundImage: AssetImage(notification.avatar),
                            ),
                            if (notification.icon != null)
                              Positioned(
                                bottom: -2,
                                right: -2,
                                child: CircleAvatar(
                                  radius: 12,
                                  backgroundColor: Colors.white,
                                  child: Icon(notification.icon,
                                      color: Colors.blue, size: 16),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: notification.userName,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                    TextSpan(
                                      text: " ${notification.text}",
                                      style: const TextStyle(color: Colors.black87),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                notification.time,
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 12,
                                ),
                              ),
                              if (notification.postImage != null)
                                Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.asset(
                                      notification.postImage!,
                                      width: double.infinity,
                                      height: 150,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              );
            }).toList(),
          ],
        ),



      ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
        children: [
          menuHeader(),       // Menu header
          const SizedBox(height: 24),
          createPageCard(),   // Create Page card
          const SizedBox(height: 40),
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 3.4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              MenuTile(icon: Icons.people, title: "Friends"),
              MenuTile(icon: Icons.group, title: "Groups"),
              MenuTile(icon: Icons.store, title: "Marketplace"),
              MenuTile(icon: Icons.bookmark, title: "Saved"),
              MenuTile(icon: Icons.event, title: "Events"),
              MenuTile(icon: Icons.flag, title: "Pages"),
            ],
          ),
          extraMenuButtons(), // See More + Help & Support + Settings & Privacy
        ],
      ),
      // ───────── Request Feed─────────
            ListView(
              shrinkWrap: true,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Friends",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget storyItem({required bool isFirst}) {
  return Container(
    margin: const EdgeInsets.only(right: 9),
    child: Stack(
      clipBehavior: Clip.none,
      children: [
        /// Story Image
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.asset(
            'assets/images/c94987157876623c19cfbc55c9443cf581-john-wick.rhorizontal.w700.webp',
            width: 120,
            height: 220,
            fit: BoxFit.cover,
          ),
        ),

        /// Profile Image (only for non-first stories)
        if (!isFirst)
          Positioned(
            top: 8,
            left: 8,
            child: CircleAvatar(
              radius: 22,
              backgroundColor: Colors.blue,
              child: CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage(
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRhrzOOpdB8ru7XHYNQuQ4EVZxUHYIp74O5koHlnM_iNelgJha2Ty7JPy1F_Yx7kp2knggY6zFR0twjvdX1H6IgRrkvd8CniCpBJ5lhBQ&s=10',
                ),
              ),
            ),
          ),

        if (isFirst)
          Positioned(
            left: 0,
            right: 0,
            bottom: -16,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topCenter,
              children: [
                /// WHITE CONTAINER
                Container(
                  margin: const EdgeInsets.only(top: 18),
                  height: 71,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    "Create Story",
                    style: TextStyle(
                      color: Colors.black, // FIXED
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),

                /// PLUS ICON (OVERLAPPING)
                Positioned(
                  top: 0,
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.blue,
                    child: const Icon(Icons.add, color: Colors.white, size: 19),
                  ),
                ),
              ],
            ),
          ),
      ],
    ),
  );
}
