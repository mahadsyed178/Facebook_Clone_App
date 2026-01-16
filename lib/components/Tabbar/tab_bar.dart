// import 'package:flutter/material.dart';
//
// class VerticalTabBar extends StatefulWidget{
//   @override
//   _VerticalTabBarState createState() => _VerticalTabBarState();
// }
// class _VerticalTabBarState extends State<VerticalTabBar>
//     with SingleTickerProviderStateMixin {
//
//   late TabController _tabController;
//
//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 5, vsync: this);
//   }
//
//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.symmetric(vertical: 0.0,horizontal: 0.0),
//       width: 145,
//       height : 215,
//       decoration: BoxDecoration(
//       borderRadius: BorderRadius.circular(34),
//         color: Colors.grey,
//       ),
//     );
//
//   }
//
// }
