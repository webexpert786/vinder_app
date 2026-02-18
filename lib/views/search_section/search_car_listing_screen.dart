import 'package:flutter/material.dart';
import '../../api_service/api_response/short_list_response.dart';
import '../../api_service/api_response/stock_list_response.dart';
import '../../app_constants/app_colors.dart';
import '../../app_constants/app_images.dart';
import '../../app_constants/app_sizes.dart';
import '../../app_utils/common_widgets/common_widget.dart';
import '../../app_utils/shimmers.dart';
import '../home_section/car_model.dart';
import '../home_section/car_story_card.dart';


class SearchCarListingScreen extends StatefulWidget {
  SearchCarListingScreen({super.key, var searchStock}) {
    Map map = searchStock as Map;
    stockListResponse = map["stockListResponse"];
  }
  StockListResponse? stockListResponse;

  @override
  State<SearchCarListingScreen> createState() => _SearchCarListingScreenState();
}

class _SearchCarListingScreenState extends State<SearchCarListingScreen> {
  final List<CarModel> cars = [
    CarModel(
      name: "Porsche Cayenne",
      price: "\$253,250.00",
      location: "USA, California",
      year: "2020",
      mileage: "15k ml",
      color: "Red / Black",
      images: [
        "assets/images/png/image_3.png",
        "assets/images/png/image_2.png",
        "assets/images/png/image_1.png",
        "assets/images/png/image_2.png"
      ],
    )
  ];
  ScrollController scrollController=ScrollController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: SafeArea(
        child:widget.stockListResponse?.result == null
            ? Shimmers.carListShimmer(scrollController)
            :widget.stockListResponse!.result!.isEmpty?RefreshIndicator(
            color: AppColors.primaryColor,
            onRefresh: () async {
            },
            child:Stack(
              children: [
                ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    Container(
                        color: Colors.transparent,
                        height: MediaQuery.of(context).size.height * 0.9,
                        child: CommonWidget().noDataFoundWidget(
                            "No Data Found",
                            "",
                            AppImages().pngImages.noSearchFound
                        )
                    ),
                  ],
                ),
                Positioned(
                  top: 15,
                  right: 25,
                  child:GestureDetector(
                    onTap: (){
                      Navigator.pop(context);
                    },
                    child:Container(
                      height: 25,
                      width: 25,
                      decoration: BoxDecoration(
                        color:AppColors.whiteColor,
                        shape: BoxShape.circle,
                      ),
                      child:Icon(
                        Icons.clear,
                        color: AppColors.blackColor,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            )
        ): Column(
          children: [
            // Expanded(
            //   child:ListView.builder(
            //     controller: scrollController,
            //     itemCount: widget.stockListResponse?.result!.length,
            //     itemBuilder: (context, index) {
            //       StockResult shortStock =
            //       widget.stockListResponse!.result![index];
            //       StockResult stockResult =
            //       convertShortlistStockToStockResult(shortStock);
            //       return SizedBox(
            //         height: AppSizes.screenHeight-50,
            //         child: Stack(
            //           children: [
            //             CarStoryCard(car: stockResult),
            //             Positioned(
            //               top: 40,
            //               right: 30,
            //               child:GestureDetector(
            //                 onTap: (){
            //                   Navigator.pop(context);
            //                 },
            //                 child:Container(
            //                   height: 30,
            //                   width: 30,
            //                   decoration: BoxDecoration(
            //                     color:AppColors.whiteColor,
            //                     shape: BoxShape.circle,
            //                   ),
            //                   child:Icon(
            //                     Icons.clear,
            //                     color: AppColors.blackColor,
            //                     size: 20,
            //                   ),
            //                 ),
            //               ),
            //             ),
            //           ],
            //         ),
            //       );
            //     },
            //   ),
            // ),
            Expanded(
              child: PageView.builder(
                controller: PageController(),
                scrollDirection: Axis.vertical,
                itemCount: widget.stockListResponse?.result?.length ?? 0,
                itemBuilder: (context, index) {
                  StockResult shortStock =
                  widget.stockListResponse!.result![index];

                  StockResult stockResult =
                  convertShortlistStockToStockResult(shortStock);

                  return Stack(
                    children: [
                      // Full screen card
                      CarStoryCard(car: stockResult),

                      // Close button
                      Positioned(
                        top: 40,
                        right: 30,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                              color: AppColors.whiteColor,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.clear,
                              color: AppColors.blackColor,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

          ],
        ),
      ),
      // body: SafeArea(child: Stack(
      //   children: [
      //     // CarStoryCard(car: cars[0]),
      //    Container(),
      //     Positioned(
      //       top: 40,
      //       right: 30,
      //       child: GestureDetector(
      //         onTap: (){
      //           Navigator.pop(context);
      //         },
      //         child: Container(
      //           height: 30,
      //           width: 30,
      //           decoration: BoxDecoration(
      //             color:AppColors.whiteColor,
      //             shape: BoxShape.circle,
      //           ),
      //           child:Icon(
      //             Icons.clear,
      //             color: AppColors.blackColor,
      //             size: 20,
      //           ),
      //         ),
      //       ),
      //     ),
      //   ],
      // )),
    );
  }
  StockResult convertShortlistStockToStockResult(StockResult stock) {
    return StockResult(
      id: stock.id,
      uniqueId: stock.uniqueId,
      vehicleId: stock.vehicleId,
      userId: stock.userId,
      stockName: stock.stockName,
      model: stock.model,
      makeId: stock.makeId,
      customMake: stock.customMake,
      color: stock.color,
      price: stock.price,
      salePrice:stock.salePrice,
      year: stock.year,
      mileage:stock.mileage,
      about: stock.about,
      moreFeatures:  stock.moreFeatures,
      ocrRawText: stock.ocrRawText,
      isOcr: stock.isOcr,
      status: stock.status,
      pics: stock.pics?.map((pic) => StockResultPics(
        url: pic.url,
        mimeType: pic.mimeType,
        uniqueId: pic.uniqueId,
      )).toList(),
      mainpic: stock.mainpic,
      windowSticker: stock.windowSticker != null
          ? StockResultPics(
        url: stock.windowSticker!.url,
        mimeType: stock.windowSticker!.mimeType,
        uniqueId: stock.windowSticker!.uniqueId,
      )
          : null,
      dealer: Dealer(
          fullAddress: stock.dealer?.fullAddress
      ),
    );
  }

}
