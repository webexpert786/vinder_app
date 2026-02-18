// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:shimmer/shimmer.dart';
// import 'package:vinder_carlising_app/app_constants/app_colors.dart';
// import 'package:vinder_carlising_app/app_constants/app_sizes.dart';
// import '../../app_constants/app_images.dart';
// import '../../app_constants/app_theme_styles.dart';
// import '../../app_routes/app_routes.dart';
// import '../../app_utils/common_widgets/common_widget.dart';
// import '../../app_utils/shimmers.dart';
// import '../../provider/dashboard_provider.dart';
//
// class CompareCarsScreen extends StatefulWidget {
//   const CompareCarsScreen({super.key});
//
//   @override
//   State<CompareCarsScreen> createState() => _CompareCarsScreenState();
// }
//
// class _CompareCarsScreenState extends State<CompareCarsScreen> {
//   DashboardProvider? dashBoardProvider;
//   ScrollController scrollController=ScrollController();
//   @override
//   Widget build(BuildContext context) {
//     dashBoardProvider = Provider.of<DashboardProvider>(context);
//     return Scaffold(
//       backgroundColor:AppColors.lightWhite,
//       bottomNavigationBar:dashBoardProvider?.shortListResponse?.result == null?SizedBox():Container(
//         margin: EdgeInsets.only(
//             top: 20,bottom: 20
//         ),
//         padding: EdgeInsets.only(
//             left: 20,right: 20
//         ),
//         height: AppSizes.fifty,
//         child: CommonWidget.commonButton(
//             buttonName:"Generate my Chart!",
//             buttonColor: AppColors.blackColor,
//             textBlackColor: false,
//             borderRadius: 5,
//             onTap: (){
//               Navigator.pushNamed(context, RouteNames.compareMatchScreen);
//             }
//         ),
//       ),
//       appBar:AppBar(
//         backgroundColor: AppColors.lightWhite,
//         title:Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//                 "Use AI to Compare Now",
//                 style:AppThemeStyles.blackSemiBold24
//             ),
//             Text(
//                 "Select up to 3 cars",
//                 style:AppThemeStyles.blackRegular16
//             ),
//           ],
//         ),
//         centerTitle: false
//       ),
//       body: SafeArea(
//         child: dashBoardProvider?.shortListResponse?.result == null
//             ? Shimmers.carListShimmer(scrollController)
//             : dashBoardProvider!.shortListResponse!.result!.isEmpty?RefreshIndicator(
//             color: AppColors.primaryColor,
//             onRefresh: () async {
//             },
//             child:ListView(
//               physics: const AlwaysScrollableScrollPhysics(),
//               children: [
//                 Container(
//                     color: Colors.transparent,
//                     height: MediaQuery.of(context).size.height * 0.8,
//                     child: CommonWidget().noDataFoundWidget(
//                         "No Data Found",
//                         "",
//                         AppImages().pngImages.noSearchFoundWhite
//                     )
//                 ),
//               ],
//             )
//         ):
//         ListView.builder(
//           padding:AppSizes.padding20,
//           controller: scrollController,
//           itemCount: dashBoardProvider!.shortListResponse!.result!.length,
//           itemBuilder: (context, index) {
//             final shortData=dashBoardProvider!.shortListResponse!.result?[index];
//             debugPrint("shortData?.pics?.first.url??""/...${shortData?.pics?.first.url??""}");
//             return Padding(
//               padding: const EdgeInsets.only(
//                 bottom: 20
//               ),
//               child:carCard(
//                 image: shortData?.pics?.first.url??"",
//                 name: shortData?.stockName??"",
//                 price: "\$${shortData?.price??""}",
//                 body: shortData?.model??"",
//                 year: shortData?.year??"",
//                 mileage:shortData?.mileage??"",
//                 color: shortData?.color??"",
//                 selected: true,
//               ),
//             );
//           },
//         ),
//         // SingleChildScrollView(
//         //   padding:AppSizes.padding20,
//         //   child: Column(
//         //     crossAxisAlignment: CrossAxisAlignment.start,
//         //     children: [
//         //       carCard(
//         //         image: "assets/images/png/image_3.png",
//         //         name: "Porsche Cayenne",
//         //         price: "\$1000,840",
//         //         body: "SUV 5 Doors",
//         //         year: "2024",
//         //         mileage: "137,000 km",
//         //         color: "Black",
//         //         selected: true,
//         //       ),
//         //       SizedBox(
//         //         height: AppSizes.twenty
//         //       ),
//         //       carCard(
//         //         image: "assets/images/png/image_1.png",
//         //         name: "Porsche Cayenne",
//         //         price: "\$1000,840",
//         //         body: "SUV 5 Doors",
//         //         year: "2024",
//         //         mileage: "137,000 km",
//         //         color: "Black",
//         //         selected: true,
//         //       ),
//         //     ],
//         //   ),
//         // ),
//       ),
//     );
//   }
//
//   Widget carCard({
//     required String image,
//     required String name,
//     required String price,
//     required String body,
//     required String year,
//     required String mileage,
//     required String color,
//     bool selected = false,
//   }) {
//     print("image....$image");
//     return Container(
//       decoration: BoxDecoration(
//         color: AppColors.whiteColor,
//         borderRadius: BorderRadius.circular(10),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             blurRadius: 16,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Stack(
//             children: [
//               ClipRRect(
//                 borderRadius: const BorderRadius.vertical(
//                   top: Radius.circular(10),
//                 ),
//                 child:CachedNetworkImage(
//                   height: 200,
//                   imageUrl:image,
//                   fit: BoxFit.cover,
//                   imageBuilder: (context, imageProvider) {
//                     return Container(
//                       decoration: BoxDecoration(
//                         image: DecorationImage(
//                           image: imageProvider,
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                     );
//                   },
//                   placeholder: (context, url) {
//                     return Shimmer.fromColors(
//                         baseColor: Colors.grey.withOpacity(0.2),
//                         highlightColor: Colors.grey.withOpacity(0.5),
//                         period: const Duration(seconds: 2),
//                         child:Container(
//                           color: AppColors.blackColor,
//                         )
//                     );
//                   },
//                   errorWidget: (context, url, error) {
//                     return Container(color: Colors.black);
//                   },
//                 ),
//                 // child: Image.asset(
//                 //   image,
//                 //   height: 200,
//                 //   width: double.infinity,
//                 //   fit: BoxFit.cover,
//                 // ),
//               ),
//               if (selected)
//                 Positioned(
//                   top: 12,
//                   right: 12,
//                   child: Container(
//                     height: 25,
//                     width: 25,
//                     decoration: BoxDecoration(
//                       color:AppColors.darkSkyColor,
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.check,
//                       color: Colors.white,
//                       size: 18,
//                     ),
//                   ),
//                 ),
//             ],
//           ),
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       name,
//                       style:AppThemeStyles.blackSemiBold22
//                     ),
//                     Text(
//                       price,
//                         style:AppThemeStyles.blackSemiBold18
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: AppSizes.ten),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     info("Body", body),
//                     info("Mileage", mileage),
//                   ],
//                 ),
//                 SizedBox(height: AppSizes.ten),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     info("Year", year),
//                     info("Color", color),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget info(String title, String value) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           title,
//           style:AppThemeStyles.blackRegular16
//         ),
//         const SizedBox(height: 4),
//         Text(
//           value,
//             style:AppThemeStyles.blackSemiBold16
//         ),
//       ],
//     );
//   }
// }

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vinder_carlising_app/app_constants/app_colors.dart';
import 'package:vinder_carlising_app/app_constants/app_sizes.dart';
import 'package:vinder_carlising_app/app_utils/overlay_support/overlays.dart';
import '../../app_constants/app_images.dart';
import '../../app_constants/app_theme_styles.dart';
import '../../app_routes/app_routes.dart';
import '../../app_utils/common_widgets/common_widget.dart';
import '../../app_utils/shimmers.dart';
import '../../provider/dashboard_provider.dart';

class CompareCarsScreen extends StatefulWidget {
  const CompareCarsScreen({super.key});

  @override
  State<CompareCarsScreen> createState() => _CompareCarsScreenState();
}

class _CompareCarsScreenState extends State<CompareCarsScreen> {
  DashboardProvider? dashBoardProvider;
  ScrollController scrollController = ScrollController();
  List<int> selectedCars = [];
  List<int> selectedStockIds = [];

  @override
  Widget build(BuildContext context) {
    dashBoardProvider = Provider.of<DashboardProvider>(context);
    return Scaffold(
      backgroundColor: AppColors.lightWhite,
      bottomNavigationBar: (dashBoardProvider?.shortListResponse?.result == null ||  dashBoardProvider!.shortListResponse!.result!.isEmpty)
          ? SizedBox()
          : Container(
        margin: EdgeInsets.only(top: 20, bottom: 20),
        padding: EdgeInsets.only(left: 20, right: 20),
        height: AppSizes.fifty,
        child: CommonWidget.commonButton(
          buttonName: "Generate my Chart!",
          buttonColor: AppColors.blackColor,
          textBlackColor: false,
          borderRadius: 5,
          onTap: () {
            if (selectedCars.length<2) {
              toast("Please select at least two car");
            } else {
              Map dataValue = {
                "stockId": selectedStockIds.join(",").toString()
              };
              Navigator.pushNamed(context, RouteNames.compareMatchScreen, arguments: dataValue);
            }
          },
        ),
      ),
      appBar: AppBar(
        backgroundColor: AppColors.lightWhite,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Use AI to Compare Now", style: AppThemeStyles.blackSemiBold24),
            Text("Select up to 3 cars", style: AppThemeStyles.blackRegular16),
          ],
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: dashBoardProvider?.shortListResponse?.result == null
            ? Shimmers.carListShimmer(scrollController)
            : dashBoardProvider!.shortListResponse!.result!.isEmpty
            ? RefreshIndicator(
          color: AppColors.primaryColor,
          onRefresh: () async {},
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              Container(
                color: Colors.transparent,
                height: MediaQuery.of(context).size.height * 0.8,
                child: CommonWidget().noDataFoundWidget(
                  "No Data Found",
                  "",
                  AppImages().pngImages.noSearchFoundWhite,
                ),
              ),
            ],
          ),
        )
            : ListView.builder(
          padding: AppSizes.padding20,
          controller: scrollController,
          itemCount: dashBoardProvider!.shortListResponse!.result!.length,
          itemBuilder: (context, index) {
            final shortData = dashBoardProvider!.shortListResponse!.result?[index];
            bool isSelected = selectedCars.contains(index);
            return Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    if (selectedCars.contains(index)) {
                      selectedCars.remove(index);
                      selectedStockIds.remove(shortData?.id);
                    } else {
                      if (selectedCars.length < 3) {
                        selectedCars.add(index);
                        selectedStockIds.add(shortData!.id!);
                      } else {
                        toast("You can select up to 3 cars only");
                      }
                    }
                  });
                },
                child: carCard(
                  image: shortData?.pics?.first.url ?? "",
                  name: shortData?.stockName ?? "",
                  price: "\$${shortData?.price ?? ""}",
                  body: shortData?.model ?? "",
                  year: shortData?.year ?? "",
                  mileage: shortData?.mileage ?? "",
                  color: shortData?.color ?? "",
                  selected: isSelected,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget carCard({
    required String image,
    required String name,
    required String price,
    required String body,
    required String year,
    required String mileage,
    required String color,
    bool selected = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                child: CachedNetworkImage(
                  height: 200,
                  imageUrl: image,
                  fit: BoxFit.cover,
                  imageBuilder: (context, imageProvider) {
                    return Container(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: imageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                  placeholder: (context, url) {
                    return Shimmer.fromColors(
                        baseColor: Colors.grey.withOpacity(0.2),
                        highlightColor: Colors.grey.withOpacity(0.5),
                        period: const Duration(seconds: 2),
                        child: Container(color: AppColors.blackColor));
                  },
                  errorWidget: (context, url, error) {
                    return Container(color: Colors.black);
                  },
                ),
              ),
              if (selected)
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    height: 25,
                    width: 25,
                    decoration: BoxDecoration(
                      color: AppColors.darkSkyColor,
                      shape: BoxShape.circle
                    ),
                    child: const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(name, style: AppThemeStyles.blackSemiBold22),
                    Text(price, style: AppThemeStyles.blackSemiBold18),
                  ],
                ),
                SizedBox(height: AppSizes.ten),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child:Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          info("Body", body),
                          info("Year", year)
                        ],
                      ),
                    ),
                    Expanded(
                      child:Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              info("Mileage", mileage),
                              info("Color", color)
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     info("Body", body),
                //     info("Mileage", mileage),
                //   ],
                // ),
                // SizedBox(height: AppSizes.ten),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     info("Year", year),
                //     info("Color", color),
                //   ],
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget info(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppThemeStyles.blackRegular16),
        const SizedBox(height: 4),
        Text(value, style: AppThemeStyles.blackSemiBold16),
      ],
    );
  }
}

