import 'package:flutter/material.dart';
import 'package:vinder_carlising_app/splash_screen.dart';
import 'package:vinder_carlising_app/views/questions_section/question_screen.dart';
import 'app_constants/app_colors.dart';
import 'app_constants/app_sizes.dart';
import 'app_constants/app_theme_styles.dart';
import 'app_routes/route_service.dart';
import 'app_utils/overlay_support/overlay_widget.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    setScreenHeightWidth(context);
    AppSizes.init(context);
    AppThemeStyles.init(context);
    return GestureDetector(
      onTap: () => hideKeyboard(context),
      child:OverlayWidget(
          MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              dialogTheme: DialogTheme(backgroundColor: AppColors.whiteColor),
              cardColor: AppColors.whiteColor,
              colorScheme: ColorScheme(
                background: AppColors.whiteColor,
                primary: AppColors.blackColor,
                brightness: Brightness.light,
                onPrimary: AppColors.whiteColor,
                onBackground: AppColors.whiteColor,
                error: AppColors.orangeDarkColor2,
                onError: AppColors.whiteColor,
                onSecondary: AppColors.blackColor,
                onSurface: AppColors.blackColor,
                secondary: AppColors.whiteColor,
                surface: AppColors.whiteColor,
              ),
            ),

            onGenerateRoute: RouterService.generateRoute,
            home:SplashScreen(),
            // home:QuestionScreen(),
          )
      ),
    );
  }

  setScreenHeightWidth(BuildContext context) {
    AppSizes.screenHeight = MediaQuery.of(context).size.height;
    AppSizes.screenWidth = MediaQuery.of(context).size.width;
  }

  void hideKeyboard(BuildContext context) {
    FocusScopeNode currentFocus = FocusScope.of(context);
    if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }
}


//
//
//
//
//
//
// class CarModel {
//   final String title;
//   final String price;
//   final String location;
//   final bool isNew;
//   final List<String> images;
//
//   CarModel({
//     required this.title,
//     required this.price,
//     required this.location,
//     required this.isNew,
//     required this.images,
//   });
// }
//
//
// class CarStoryScreen extends StatelessWidget {
//   CarStoryScreen({super.key});
//
//   final List<CarModel> cars = [
//     CarModel(
//       title: "Ferrari SF90 Spider",
//       price: "\$253,250.00",
//       location: "USA, California",
//       isNew: true,
//       images: [
//         "assets/cars/ferrari1.jpg",
//         "assets/cars/ferrari2.jpg",
//       ],
//     ),
//     CarModel(
//       title: "Porsche Cayenne",
//       price: "\$253,250.00",
//       location: "USA, California",
//       isNew: false,
//       images: [
//         "assets/cars/porsche1.jpg",
//         "assets/cars/porsche2.jpg",
//       ],
//     ),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Swiper(
//         itemCount: cars.length,
//         loop: false,
//         physics: const BouncingScrollPhysics(),
//         itemBuilder: (context, index) {
//           return CarStoryCard(car: cars[index]);
//         },
//       ),
//     );
//   }
// }
//
// class CarStoryCard extends StatefulWidget {
//   final CarModel car;
//   const CarStoryCard({super.key, required this.car});
//
//   @override
//   State<CarStoryCard> createState() => _CarStoryCardState();
// }
//
// class _CarStoryCardState extends State<CarStoryCard> {
//   int currentStory = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         /// IMAGE STORY SWIPER
//         Swiper(
//           itemCount: widget.car.images.length,
//           autoplay: true,
//           autoplayDelay: 3000,
//           loop: false,
//           onIndexChanged: (index) {
//             setState(() => currentStory = index);
//           },
//           itemBuilder: (context, index) {
//             return Container();
//             // return Image.asset(
//             //   widget.car.images[index],
//             //   fit: BoxFit.cover,
//             //   width: double.infinity,
//             //   height: double.infinity,
//             // );
//           },
//         ),
//
//         /// TOP STORY INDICATOR
//         Positioned(
//           top: 50,
//           left: 16,
//           right: 16,
//           child: Row(
//             children: List.generate(
//               widget.car.images.length,
//                   (index) => Expanded(
//                 child: Container(
//                   margin: const EdgeInsets.symmetric(horizontal: 4),
//                   height: 3,
//                   decoration: BoxDecoration(
//                     color: index <= currentStory
//                         ? Colors.white
//                         : Colors.white.withOpacity(0.3),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//
//         /// BOTTOM GRADIENT
//         Positioned(
//           left: 0,
//           right: 0,
//           bottom: 0,
//           child: Container(
//             padding: const EdgeInsets.all(20),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.bottomCenter,
//                 end: Alignment.topCenter,
//                 colors: [
//                   Colors.black.withOpacity(0.95),
//                   Colors.transparent,
//                 ],
//               ),
//             ),
//             child: _carInfo(),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _carInfo() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         if (widget.car.isNew)
//           const Text("⭐ NEW", style: TextStyle(color: Colors.yellow)),
//
//         const SizedBox(height: 6),
//         Text(
//           widget.car.title,
//           style: const TextStyle(
//             fontSize: 26,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//
//         const SizedBox(height: 6),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               widget.car.location,
//               style: TextStyle(color: Colors.white70),
//             ),
//             Text(
//               widget.car.price,
//               style: const TextStyle(
//                 fontSize: 20,
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),
//
//         const SizedBox(height: 16),
//       ],
//     );
//   }
// }




// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:app_links/app_links.dart'; // Updated import
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'DigiLocker Pancard Fetcher',
//       home: PancardFetchScreen(),
//     );
//   }
// }
//
// class PancardFetchScreen extends StatefulWidget {
//   @override
//   _PancardFetchScreenState createState() => _PancardFetchScreenState();
// }
//
// class _PancardFetchScreenState extends State<PancardFetchScreen> {
//   String? _pancardDetails = '';
//   late AppLinks _appLinks;  // Declare AppLinks instance
//
//   @override
//   void initState() {
//     super.initState();
//     _appLinks = AppLinks(onAppLink: (Uri uri, String stringUri) {
//
//     });  // Initialize AppLinks without onAppLink
//     handleRedirect();
//   }
//   void handleRedirect() async {
//     try {
//       // Get the initial deep link (when app is first launched)
//       final initialUri = await _appLinks.getInitialAppLink();  // Correct method
//       if (initialUri != null) {
//         // Parse the initial deep link URI
//         final String? authorizationCode = initialUri.queryParameters['code'];
//
//         if (authorizationCode != null) {
//           // Fetch Pancard details using the authorization code
//           fetchPancardDetails(authorizationCode);
//         }
//       }
//
//       // Listen for future deep links while the app is already open
//       // _appLinks.getInitialAppLink().listen((Uri uri) {
//       //   final String? authorizationCode = uri.queryParameters['code'];
//       //   if (authorizationCode != null) {
//       //     fetchPancardDetails(authorizationCode);
//       //   }
//       // });
//     } catch (e) {
//       print("Error handling redirect: $e");
//     }
//   }
//
//   // Fetch Pancard details using the authorization code
//   void fetchPancardDetails(String authorizationCode) async {
//     final String backendUrl = 'https://app.actoloan.com/api/v1/applications/otp/users/digilocker/callback?code=$authorizationCode';
//
//     try {
//       final response = await fetchDataFromBackend(backendUrl); // Call backend API
//       setState(() {
//         _pancardDetails = response; // Display Pancard data
//       });
//     } catch (e) {
//       setState(() {
//         _pancardDetails = 'Error fetching Pancard details';
//       });
//     }
//   }
//
//   // This function simulates calling the backend API
//   Future<String> fetchDataFromBackend(String url) async {
//     // Implement an actual HTTP request to your backend to get Pancard details.
//     await Future.delayed(Duration(seconds: 2)); // Simulating network delay
//     return 'Pancard Details: XYZ123456'; // Simulate response (replace with actual data)
//   }
//
//   // Launch DigiLocker OAuth URL
//   void openDigiLockerAuthPage() async {
//     final String clientId = 'SJD1618F4B';
//     final String redirectUri = 'https://app.actoloan.com/api/v1/applications/otp/users/digilocker/callback';
//     final String authUrl = 'https://digilocker.gov.in/oauth2/authorize?client_id=$clientId&response_type=code&redirect_uri=$redirectUri';
//
//     final Uri uri = Uri.parse(authUrl);
//
//     // Check if the URL can be launched
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri);
//     } else {
//       throw 'Could not launch $authUrl';
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('DigiLocker Pancard Fetcher'),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             ElevatedButton(
//               onPressed: openDigiLockerAuthPage, // Initiate OAuth flow
//               child: Text('Fetch Pancard Details'),
//             ),
//             SizedBox(height: 20),
//             Text(_pancardDetails ?? 'No data fetched yet'),
//           ],
//         ),
//       ),
//     );
//   }
// }
