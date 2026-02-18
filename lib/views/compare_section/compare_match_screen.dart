import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../../app_constants/app_colors.dart';
import '../../app_constants/app_sizes.dart';
import '../../app_constants/app_theme_styles.dart';
import '../../provider/comparison_provider.dart';


// class CompareMatchScreen extends StatelessWidget {
//   CompareMatchScreen({super.key, var stockData}) {
//     Map map = stockData as Map;
//     stockId = map["stockId"];
//   }
//   String? stockId;
//
//   @override
//   Widget build(BuildContext context) {
//     print("stockId..$stockId");
//     return ChangeNotifierProvider(
//       create: (_) => ComparisonProvider.initial(
//         buildContext: context,
//         from: "compareMatchScreen",
//         id: stockId
//       ),
//       child: Consumer<ComparisonProvider>(
//         builder: (context, comparisonProvider, child) {
//           return Scaffold(
//             backgroundColor:AppColors.lightWhite,
//             appBar:AppBar(
//               backgroundColor: AppColors.lightWhite,
//               leading: GestureDetector(
//                 onTap: (){
//                   Navigator.pop(context);
//                 },
//                 child: Container(
//                   height: 20,
//                   width: 20,
//                   margin: AppSizes.padding10,
//                   decoration: BoxDecoration(
//                       color: AppColors.blackColor,
//                       shape: BoxShape.circle
//                   ),
//                   child: Center(child: Icon(Icons.arrow_back_ios_new, color:AppColors.whiteColor,size: AppSizes.twenty)),
//                 ),
//               ),
//               title: Text(
//                   "AI Car Comparison",
//                   style:AppThemeStyles.blackSemiBold24
//               ),
//               centerTitle: true,
//             ),
//             body:comparisonProvider.comparisonListResponse?.result==null?Container():Padding(
//               padding:AppSizes.padding20,
//               child: SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children:  [
//                     CarCompareCard(
//                         image: 'assets/images/png/image_1.png',
//                         title: 'Porsche cayenne',
//                         price: '\$125,40',
//                         body: 'SUV 5 Doors',
//                         year: '2024',
//                         mileage: '10,000 km',
//                         color: 'Black',
//                         compatibility: 0.5
//                     ),
//                     SizedBox(width: 5),
//                     SizedBox(
//                       height: AppSizes.screenHeight*0.8,
//                       child: CustomPaint(
//                         painter: _VerticalDottedLinePainter(),
//                       ),
//                     ),
//                     SizedBox(width: 5),
//                     CarCompareCard(
//                       image: 'assets/images/png/image_2.png',
//                       title: 'Toyota Camry',
//                       price: '\$175,50',
//                       body: 'SUV 2 Doors',
//                       year: '2022',
//                       mileage: '15,000 km',
//                       color: 'White',
//                       compatibility: 0.8,
//                     ),
//                     SizedBox(width: 5),
//                     SizedBox(
//                       height: AppSizes.screenHeight*0.8,
//                       child: CustomPaint(
//                         painter: _VerticalDottedLinePainter(),
//                       ),
//                     ),
//                     SizedBox(width: 5),
//                     CarCompareCard(
//                       image: 'assets/images/png/image_1.png',
//                       title: 'Porsche cayenne',
//                       price: '\$125,40',
//                       body: 'SUV 5 Doors',
//                       year: '2024',
//                       mileage: '10,000 km',
//                       color: 'Black',
//                       compatibility: 0.5,
//                     ),
//                     SizedBox(width: 5),
//                     SizedBox(
//                       height: AppSizes.screenHeight*0.8,
//                       child: CustomPaint(
//                         painter: _VerticalDottedLinePainter(),
//                       ),
//                     ),
//                     SizedBox(width: 5),
//                     CarCompareCard(
//                       image: 'assets/images/png/image_2.png',
//                       title: 'Toyota Camry',
//                       price: '\$175,50',
//                       body: 'SUV 2 Doors',
//                       year: '2022',
//                       mileage: '15,000 km',
//                       color: 'White',
//                       compatibility: 0.8,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//
//   }
// }

class CompareMatchScreen extends StatelessWidget {
  final String? stockId;

  CompareMatchScreen({super.key, var stockData}) : stockId = stockData["stockId"];

  @override
  Widget build(BuildContext context) {
    print("stockId...$stockId");
    return ChangeNotifierProvider(
      create: (_) => ComparisonProvider.initial(
        buildContext: context,
        from: "compareMatchScreen",
        id: stockId,
      ),
      child: Consumer<ComparisonProvider>(
        builder: (context, comparisonProvider, child) {
          return Scaffold(
            backgroundColor: AppColors.lightWhite,
            appBar: AppBar(
              backgroundColor: AppColors.lightWhite,
              leading: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  height: 20,
                  width: 20,
                  margin: AppSizes.padding10,
                  decoration: BoxDecoration(
                    color: AppColors.blackColor,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(
                      Icons.arrow_back_ios_new,
                      color: AppColors.whiteColor,
                      size: AppSizes.twenty,
                    ),
                  ),
                ),
              ),
              title: Text("AI Car Comparison", style: AppThemeStyles.blackSemiBold24),
              centerTitle: true,
            ),
            body: comparisonProvider.comparisonListResponse?.result == null
                ? Container() // Show nothing if data is unavailable
                : Padding(
              padding: AppSizes.padding20,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(
                    comparisonProvider.comparisonListResponse!.result!.length,
                        (index) {
                      final car = comparisonProvider.comparisonListResponse!.result![index];
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CarCompareCard(
                            image: car.pics?.first.url??"",
                            title: car.stockName ?? "Unknown",
                            price: '\$${car.price ?? "N/A"}',
                            body: 'SUV 5 Doors',
                            year: car.year ?? "N/A",
                            mileage: car.mileage ?? "N/A",
                            color: car.color ?? "N/A",
                            compatibility: (car.compatibility ?? 0) / 100,
                          ),
                          SizedBox(width: 5),
                          if(index!=comparisonProvider.comparisonListResponse!.result!.length-1)
                          SizedBox(
                            height: AppSizes.screenHeight * 0.7,
                            child: CustomPaint(
                              painter: _VerticalDottedLinePainter(),
                            ),
                          ),
                          SizedBox(width: 5),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}


// class CarCompareCard extends StatelessWidget {
//   final String image;
//   final String title;
//   final String price;
//   final String body;
//   final String year;
//   final String mileage;
//   final String color;
//   final double compatibility;
//
//   const CarCompareCard({
//     super.key,
//     required this.image,
//     required this.title,
//     required this.price,
//     required this.body,
//     required this.year,
//     required this.mileage,
//     required this.color,
//     required this.compatibility,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 250,
//       decoration: BoxDecoration(
//         color:AppColors.lightWhite,
//         borderRadius: BorderRadius.circular(5),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           ClipRRect(
//             borderRadius: const BorderRadius.vertical(top: Radius.circular(5)),
//             child: Image.asset(
//               image,
//               height: 180,
//               width: double.infinity,
//               fit: BoxFit.cover,
//             ),
//           ),
//           Padding(
//             padding:AppSizes.padding10,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(title,
//                     style:AppThemeStyles.blackBold22
//                 ),
//                 SizedBox(height: AppSizes.ten),
//                 const DottedDivider(),
//                 infoRow('Price', price),
//                 infoRow('Body', body),
//                 infoRow('Year', year),
//                 infoRow('Mileage', mileage),
//                 infoRow('Color', color),
//                 SizedBox(height: AppSizes.ten),
//                 Container(
//                   width: 250,
//                   margin: EdgeInsets.zero,
//                   padding: AppSizes.padding10,
//                   decoration: BoxDecoration(
//                     color: AppColors.whiteColor
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                        Text(
//                         'Compatibility',
//                           style:AppThemeStyles.blackSemiBold16
//                       ),
//                       SizedBox(height: AppSizes.ten),
//                       Align(
//                         alignment: Alignment.centerRight,
//                         child: Text(
//                           '${(compatibility * 100).toInt()}%',
//                             style:AppThemeStyles.blackSemiBold16
//                         ),
//                       ),
//                       SizedBox(height: AppSizes.ten),
//                       LinearProgressIndicator(
//                         value: compatibility,
//                         minHeight: 10,
//                         borderRadius: BorderRadius.circular(40),
//                         backgroundColor: AppColors.redColor.withOpacity(0.2),
//                         valueColor: AlwaysStoppedAnimation<Color>(AppColors.redColor),
//                       )
//                     ],
//                   ),
//                 ),
//
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//
//   Widget infoRow(String label, String value) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//          SizedBox(height: AppSizes.ten),
//         Text(
//           label,
//             style:AppThemeStyles.blackRegular16
//         ),
//         SizedBox(height: AppSizes.five),
//         Text(
//           value,
//             style:AppThemeStyles.blackSemiBold16
//         ),
//         SizedBox(height: AppSizes.ten),
//         const DottedDivider(),
//       ],
//     );
//   }
// }

class CarCompareCard extends StatelessWidget {
  final String image;
  final String title;
  final String price;
  final String body;
  final String year;
  final String mileage;
  final String color;
  final double compatibility;

  const CarCompareCard({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.body,
    required this.year,
    required this.mileage,
    required this.color,
    required this.compatibility,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      decoration: BoxDecoration(
        color: AppColors.lightWhite,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(5),bottom: Radius.circular(5)),
            child:CachedNetworkImage(
              imageUrl:image,
              height: 160,
              width: double.infinity,
              fit: BoxFit.cover,
              imageBuilder: (context, imageProvider) {
                return Container(
                  height: 160,
                  width: double.infinity,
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
                    child:Container(
                      color: AppColors.whiteColor,
                    )
                );
              },
              errorWidget: (context, url, error) {
                return Container(
                    height: 160,
                    width: double.infinity,
                    color: AppColors.whiteColor);
              },
            ),
            // child: Image.asset(
            //   image,
            //   height: 180,
            //   width: double.infinity,
            //   fit: BoxFit.cover,
            // ),
          ),
          Padding(
            padding: AppSizes.padding10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppThemeStyles.blackBold22),
                SizedBox(height: AppSizes.ten),
                const DottedDivider(),
                infoRow('Price', price),
                infoRow('Body', body),
                infoRow('Year', year),
                infoRow('Mileage', mileage),
                infoRow('Color', color),
                SizedBox(height: AppSizes.ten),
                Container(
                  width: 250,
                  margin: EdgeInsets.zero,
                  padding: AppSizes.padding10,
                  decoration: BoxDecoration(color: AppColors.whiteColor),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Compatibility', style: AppThemeStyles.blackSemiBold16),
                      SizedBox(height: AppSizes.ten),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text('${(compatibility * 100).toInt()}%', style: AppThemeStyles.blackSemiBold16),
                      ),
                      SizedBox(height: AppSizes.ten),
                      LinearProgressIndicator(
                        value: compatibility,
                        minHeight: 10,
                        borderRadius: BorderRadius.circular(40),
                        backgroundColor: AppColors.redColor.withOpacity(0.2),
                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.redColor),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget infoRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: AppSizes.ten),
        Text(label, style: AppThemeStyles.blackRegular16),
        SizedBox(height: AppSizes.five),
        Text(value, style: AppThemeStyles.blackSemiBold16),
        SizedBox(height: AppSizes.ten),
        const DottedDivider(),
      ],
    );
  }
}


class DottedDivider extends StatelessWidget {
  final double height;
  final Color color;

  const DottedDivider({
    super.key,
    this.height = 1,
    this.color = Colors.grey,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DottedLinePainter(color: color),
      child: SizedBox(
        height: height,
        width: double.infinity,
      ),
    );
  }
}

class _DottedLinePainter extends CustomPainter {
  final Color color;

  _DottedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;

    const dashWidth = 4;
    const dashSpace = 4;
    double startX = 0;

    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, 0),
        Offset(startX + dashWidth, 0),
        paint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}



class _VerticalDottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey
      ..strokeWidth = 1;

    const dashHeight = 6;
    const dashSpace = 6;
    double startY = 0;

    while (startY < size.height) {
      canvas.drawLine(
        Offset(size.width / 2, startY),
        Offset(size.width / 2, startY + dashHeight),
        paint,
      );
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}