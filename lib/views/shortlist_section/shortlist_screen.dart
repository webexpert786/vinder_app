import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vinder_carlising_app/app_constants/app_colors.dart';
import 'package:vinder_carlising_app/app_constants/app_sizes.dart';
import '../../api_service/api_response/short_list_response.dart';
import '../../api_service/api_response/stock_list_response.dart';
import '../../app_constants/app_images.dart';
import '../../app_utils/common_widgets/common_widget.dart';
import '../../app_utils/shimmers.dart';
import '../../provider/dashboard_provider.dart';
import '../home_section/car_model.dart';
import '../home_section/car_story_card.dart';


class ShortlistScreen extends StatefulWidget {
  const ShortlistScreen({super.key});

  @override
  State<ShortlistScreen> createState() => _ShortlistScreenState();
}

class _ShortlistScreenState extends State<ShortlistScreen> {
  DashboardProvider? dashBoardProvider;
  final PageController _pageController = PageController();
  ScrollController scrollController=ScrollController();
  final List<CarModel> carss = [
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
  @override
  Widget build(BuildContext context) {
    dashBoardProvider = Provider.of<DashboardProvider>(context);
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: SafeArea(
        child: dashBoardProvider?.shortListResponse?.result == null
            ? Shimmers.carListShimmer(scrollController)
            : dashBoardProvider!.shortListResponse!.result!.isEmpty?RefreshIndicator(
            color: AppColors.primaryColor,
            onRefresh: () async {
            },
            child:ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                Container(
                    color: Colors.transparent,
                    height: MediaQuery.of(context).size.height * 0.8,
                    child: CommonWidget().noDataFoundWidget(
                      "No Data Found",
                      "",
                      AppImages().pngImages.icNoCarListing
                    )
                ),
              ],
            )
        ):Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                scrollDirection: Axis.vertical,
                itemCount: dashBoardProvider!.shortListResponse!.result!.length,
                itemBuilder: (context, index) {
                  ShortStock shortStock =
                  dashBoardProvider!.shortListResponse!.result![index];
                  StockResult stockResult =
                  convertShortlistStockToStockResult(shortStock);
                  return CarStoryCard(
                    car: stockResult,
                  );
                },
              ),
              // child:ListView.builder(
              //   controller: scrollController,
              //   itemCount: dashBoardProvider!.shortListResponse!.result!.length,
              //   itemBuilder: (context, index) {
              //     ShortStock shortStock =
              //     dashBoardProvider!.shortListResponse!.result![index];
              //     StockResult stockResult =
              //     convertShortlistStockToStockResult(shortStock);
              //     return SizedBox(
              //       height: AppSizes.screenHeight-50,
              //       child: CarStoryCard(car: stockResult),
              //     );
              //   },
              // ),
            ),
          ],
        ),
      ),
    );
  }
  StockResult convertShortlistStockToStockResult(ShortStock stock) {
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
