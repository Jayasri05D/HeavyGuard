// import 'package:flutter/material.dart';

// import '../../core/constants/app_colors.dart';
// import '../../widgets/report_tile.dart';
// import '../../widgets/stat_card.dart';
// import '../../widgets/upload_card.dart';
// import '../../routes/app_routes.dart';
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {

//   int currentIndex = 0;

//   @override
//   Widget build(BuildContext context) {

//     return Scaffold(

//       backgroundColor: AppColors.background,

//       appBar: AppBar(
//         backgroundColor: AppColors.background,
//         elevation: 0,
//         title: const Text(
//           "HeavyGuard",
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         actions: [
//           IconButton(
//             onPressed: () {},
//             icon: const Icon(Icons.notifications_none),
//           )
//         ],
//       ),

//       body: SingleChildScrollView(

//         padding: const EdgeInsets.all(16),

//         child: Column(

//           crossAxisAlignment: CrossAxisAlignment.start,

//           children: [

//             const Text(
//               "Good Morning 👋",
//               style: TextStyle(
//                 fontSize: 18,
//                 color: AppColors.textLight,
//               ),
//             ),

//             const SizedBox(height: 5),

//             const Text(
//               "Jayasri",
//               style: TextStyle(
//                 fontSize: 28,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),

//             const SizedBox(height: 25),

//             UploadCard(
//               onTap: () {
//               Navigator.pushNamed(
//       context,
//       AppRoutes.upload,
//     );
//               },
//             ),

//             const SizedBox(height: 25),

//             const Text(
//               "Quick Statistics",
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),

//             const SizedBox(height: 15),

//             Row(
//               children: const [
//                 StatCard(
//                   title: "Reports",
//                   value: "12",
//                   icon: Icons.description,
//                   color: Colors.blue,
//                 ),
//                 SizedBox(width: 12),
//                 StatCard(
//                   title: "Standards",
//                   value: "4",
//                   icon: Icons.rule,
//                   color: Colors.green,
//                 ),
//               ],
//             ),

//             const SizedBox(height: 12),

//             Row(
//               children: const [
//                 StatCard(
//                   title: "AI Reports",
//                   value: "8",
//                   icon: Icons.auto_awesome,
//                   color: Colors.orange,
//                 ),
//                 SizedBox(width: 12),
//                 StatCard(
//                   title: "Locations",
//                   value: "5",
//                   icon: Icons.location_on,
//                   color: Colors.purple,
//                 ),
//               ],
//             ),

//             const SizedBox(height: 30),

//             const Text(
//               "Recent Reports",
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 20,
//               ),
//             ),

//             const SizedBox(height: 15),

//             const ReportTile(
//               fileName: "GroundWater_Report.pdf",
//               risk: "High",
//               date: "Yesterday",
//             ),

//             const ReportTile(
//               fileName: "Lake_Sample.pdf",
//               risk: "Moderate",
//               date: "2 days ago",
//             ),

//             const ReportTile(
//               fileName: "Village_Water.pdf",
//               risk: "Safe",
//               date: "Last Week",
//             ),
//           ],
//         ),
//       ),

//       bottomNavigationBar: NavigationBar(

//         selectedIndex: currentIndex,

//         onDestinationSelected: (index) {

//           setState(() {

//             currentIndex = index;

//           });

//         },

//         destinations: const [

//           NavigationDestination(
//             icon: Icon(Icons.home_outlined),
//             selectedIcon: Icon(Icons.home),
//             label: "Home",
//           ),

//           NavigationDestination(
//             icon: Icon(Icons.description_outlined),
//             selectedIcon: Icon(Icons.description),
//             label: "Reports",
//           ),

//           NavigationDestination(
//             icon: Icon(Icons.person_outline),
//             selectedIcon: Icon(Icons.person),
//             label: "Profile",
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../widgets/upload_card.dart';
import '../../routes/app_routes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  String getGreeting() {
  final hour = DateTime.now().hour;

  if (hour < 12) {
    return "Good Morning 👋";
  } else if (hour < 17) {
    return "Good Afternoon ☀️";
  } else if (hour < 21) {
    return "Good Evening 🌇";
  } else {
    return "Good Night 🌙";
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text(
          "HeavyGuard",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        // actions: [
        //   IconButton(
        //     onPressed: () {},
        //     icon: const Icon(Icons.notifications_none),
        //   ),
        // ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
  getGreeting(),
  style: const TextStyle(
    fontSize: 18,
    color: AppColors.textLight,
  ),
),
            const SizedBox(height: 5),

            const Text(
              "Jayasri",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            UploadCard(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.upload,
                );
              },
            ),
          ],
        ),
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,

        // onDestinationSelected: (index) {
        //   setState(() {
        //     currentIndex = index;
        //   });
        // },
        onDestinationSelected: (index) {
  setState(() {
    currentIndex = index;
  });

  if (index == 1) {
    Navigator.pushNamed(
      context,
      AppRoutes.profile,
    );
  }
},

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: "Home",
          ),

          // NavigationDestination(
          //   icon: Icon(Icons.description_outlined),
          //   selectedIcon: Icon(Icons.description),
          //   label: "Reports",
          // ),

          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}