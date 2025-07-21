// import 'package:flutter/material.dart';
// import 'package:news_app1/pages/home.dart';
// import 'package:news_app1/pages/profile.dart';
// import 'package:news_app1/pages/saved_news.dart';
// import 'package:news_app1/pages/search.dart';
//
// class BottomNavigation extends StatefulWidget {
//   @override
//   State<BottomNavigation> createState() => _BottomNavigationState();
// }
//
// class _BottomNavigationState extends State<BottomNavigation> {
//   int selectedindex = 0;
//
//
//   PageController pageController = PageController();
//
//   void onItemTapped(int index){
//     setState(() {
//       selectedindex = index;
//     });
//     pageController.jumpToPage(index);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//     body: PageView(
//       controller: pageController,
//       onPageChanged: (index){
//         setState(() {
//           selectedindex= index;
//         });
//       },
//       children: [
//         Home(),
//         SearchNews(),
//         SavedNews(),
//         Profile(),
//       ],
//     ),
//
//       bottomNavigationBar: BottomNavigationBar(
//         items: const <BottomNavigationBarItem>[
//           BottomNavigationBarItem(
//               icon: Icon(
//                 Icons.home,
//               ),
//               label: 'Home'),
//           BottomNavigationBarItem(
//               icon: Icon(
//                 Icons.search,
//               ),
//               label: 'Search'),
//           BottomNavigationBarItem(
//               icon: Icon(
//                 Icons.save,
//               ),
//               label: 'Saved'),
//           BottomNavigationBarItem(
//               icon: Icon(
//                 Icons.person,
//               ),
//               label: 'Profile'),
//         ], currentIndex: selectedindex,
//         selectedItemColor: Colors.green,
//         unselectedItemColor: Colors.grey,
//         onTap: onItemTapped,
//       ),
//
//     );
//   }
// }
