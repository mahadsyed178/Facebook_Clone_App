// // import 'package:flutter/material.dart';
//
// // class AddOrRemove extends StatefulWidget {
// //   const AddOrRemove({super.key});
//
// //   @override
// //   State<AddOrRemove> createState() => _AddOrRemoveState();
// // }
//
// // class _AddOrRemoveState extends State<AddOrRemove> {
// //   @override
// //   Widget build(BuildContext context) {
// //     return ListView.separated(
// //       itemCount: 10,
// //       shrinkWrap: true,
// //       physics: NeverScrollableScrollPhysics(),
// //       itemBuilder: (context, index) {
// //         return Row(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             CircleAvatar(
// //               radius: 45,
// //               backgroundImage: AssetImage('assets/images/download (12).jpg'),
// //             ),
// //             SizedBox(width: 8),
//
// //             // 👇 FIX: Column wrapped with Expanded
// //             Expanded(
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Text(
// //                     "Beniditch CumberBatch",
// //                     style: TextStyle(fontWeight: FontWeight.w700, fontSize: 19),
// //                   ),
//
// //                   TextButton.icon(
// //                     onPressed: () {},
// //                     icon: CircleAvatar(
// //                       radius: 15,
// //                       backgroundImage: AssetImage(
// //                         'assets/images/Sabrina-Carpenter-charity-record.webp',
// //                       ),
// //                     ),
// //                     label: Text(
// //                       "1 mutual friend",
// //                       style: TextStyle(fontSize: 14),
// //                     ),
// //                     style: TextButton.styleFrom(
// //                       foregroundColor: Color(0xFF1877F2), // Facebook blue
// //                       padding: EdgeInsets.zero,
// //                       minimumSize: Size(0, 0),
// //                     ),
// //                   ),
//
// //                   Row(
// //                     children: [
// //                       Expanded(
// //                         child: ElevatedButton(
// //                           onPressed: () {},
// //                           style: ElevatedButton.styleFrom(
// //                             backgroundColor: Color(0xFF1877F2),
// //                             foregroundColor: Colors.white,
// //                             shape: RoundedRectangleBorder(
// //                               borderRadius: BorderRadius.circular(6),
// //                             ),
// //                             elevation: 0,
// //                             minimumSize: Size(0, 42),
// //                           ),
// //                           child: Text("Add Friend"),
// //                         ),
// //                       ),
// //                       SizedBox(width: 10),
// //                       Expanded(
// //                         child: OutlinedButton(
// //                           onPressed: () {},
// //                           style: OutlinedButton.styleFrom(
// //                             backgroundColor: Color(0xFFE4E6EB),
// //                             foregroundColor: Colors.black,
// //                             side: BorderSide(color: Color(0xFFE4E6EB)),
// //                             shape: RoundedRectangleBorder(
// //                               borderRadius: BorderRadius.circular(6),
// //                             ),
// //                             minimumSize: Size(0, 42),
// //                           ),
// //                           child: Text("Remove Friend"),
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         );
// //       },
// //       separatorBuilder: (BuildContext context, int index) {
// //         return const SizedBox(height: 20);
// //       },
// //     );
// //   }
// // }
//
// import 'package:flutter/material.dart';
//
// class AddOrRemove extends StatefulWidget {
//   const AddOrRemove({super.key});
//
//   @override
//   State<AddOrRemove> createState() => _AddOrRemoveState();
// }
//
// class _AddOrRemoveState extends State<AddOrRemove> {
//   @override
//   Widget build(BuildContext context) {
//     return ListView.separated(
//       itemCount: 10,
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       itemBuilder: (context, index) {
//         return Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const CircleAvatar(
//               radius: 45,
//               backgroundImage: AssetImage('assets/images/download (12).jpg'),
//             ),
//             const SizedBox(width: 8),
//
//             // Main content
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Beniditch CumberBatch",
//                     style: TextStyle(fontWeight: FontWeight.w700, fontSize: 19),
//                   ),
//
//                   // Mutual friends with TWO pictures
//                   TextButton(
//                     onPressed: () {},
//                     style: TextButton.styleFrom(
//                       foregroundColor: const Color(0xFF1877F2),
//                       padding: EdgeInsets.zero,
//                       minimumSize: const Size(0, 0),
//                     ),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: const [
//                         CircleAvatar(
//                           radius: 15,
//                           backgroundImage: AssetImage(
//                             'assets/images/Sabrina-Carpenter-charity-record.webp',
//                           ),
//                         ),
//                         SizedBox(width: 4),
//                         CircleAvatar(
//                           radius: 15,
//                           backgroundImage: AssetImage(
//                             'assets/images/images (11).jpg',
//                           ),
//                         ),
//                         SizedBox(width: 8),
//                         Text(
//                           "2 mutual friends",
//                           style: TextStyle(fontSize: 14),
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   const SizedBox(height: 6),
//
//                   Row(
//                     children: [
//                       Expanded(
//                         child: ElevatedButton(
//                           onPressed: () {},
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: const Color(0xFF1877F2),
//                             foregroundColor: Colors.white,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(6),
//                             ),
//                             elevation: 0,
//                             minimumSize: const Size(0, 42),
//                           ),
//                           child: const Text("Add Friend"),
//                         ),
//                       ),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: OutlinedButton(
//                           onPressed: () {},
//                           style: OutlinedButton.styleFrom(
//                             backgroundColor: const Color(0xFFE4E6EB),
//                             foregroundColor: Colors.black,
//                             side: const BorderSide(color: Color(0xFFE4E6EB)),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(6),
//                             ),
//                             minimumSize: const Size(0, 42),
//                           ),
//                           child: const Text("Remove Friend"),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         );
//       },
//       separatorBuilder: (context, index) => const SizedBox(height: 20),
//     );
//   }
// }
import 'package:flutter/material.dart';

class AddOrRemove extends StatefulWidget {
  const AddOrRemove({Key? key}) : super(key: key);

  @override
  State<AddOrRemove> createState() => _AddOrRemoveState();
}

class _AddOrRemoveState extends State<AddOrRemove> {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: 10,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) =>
      const SizedBox(height: 20),
      itemBuilder: (context, index) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(
              radius: 45,
              backgroundImage: AssetImage(
                'assets/images/download (12).jpg',
              ),
            ),
            const SizedBox(width: 8),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Beniditch CumberBatch",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 19,
                    ),
                  ),

                  // Mutual friends (overlapping avatars)
                  TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      foregroundColor: const Color(0xFF1877F2),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 40,
                          height: 30,
                          child: Stack(
                            children: const [
                              CircleAvatar(
                                radius: 15,
                                backgroundImage: AssetImage(
                                  'assets/images/Sabrina-Carpenter-charity-record.webp',
                                ),
                              ),
                              Positioned(
                                left: 16,
                                child: CircleAvatar(
                                  radius: 15,
                                  backgroundImage: AssetImage(
                                    'assets/images/images (11).jpg',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          "2 mutual friends",
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                            const Color(0xFF1877F2),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            minimumSize: const Size(0, 42),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(6),
                            ),
                          ),
                          child: const Text("Add Friend"),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            backgroundColor:
                            const Color(0xFFE4E6EB),
                            foregroundColor: Colors.black,
                            side: const BorderSide(
                              color: Color(0xFFE4E6EB),
                            ),
                            minimumSize: const Size(0, 42),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(6),
                            ),
                          ),
                          child: const Text("Remove Friend"),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

