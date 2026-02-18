import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vinder_carlising_app/app_constants/app_colors.dart';
import 'package:vinder_carlising_app/app_constants/app_sizes.dart';
import '../../api_service/api_response/stock_detail_response.dart';
import '../../app_constants/app_images.dart';
import '../../app_constants/app_theme_styles.dart';
import '../../app_utils/common_widgets/common_widget.dart';
import '../../app_utils/common_widgets/full_screenImage_viewer.dart';
import '../../app_utils/shimmers.dart';
import '../../provider/stock_provider.dart';
import 'contact_form_pop.dart';


class CarDetailScreen extends StatefulWidget {
  CarDetailScreen({super.key, var carData}) {
    Map map = carData as Map;
    carId = map["carId"];
  }
  String? carId;

  @override
  State<CarDetailScreen> createState() => _CarDetailScreenState();
}

class _CarDetailScreenState extends State<CarDetailScreen> {
  ScrollController scrollController=ScrollController();
  int currentIndex = 0;
  // final List<String> images = [
  //   "assets/images/png/image_1.png",
  //   "assets/images/png/image_2.png",
  //   "assets/images/png/image_1.png",
  //   "assets/images/png/image_2.png",
  // ];
  void openFullPreview(StockDetailResult stockDetailResult) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.black.withOpacity(0.9),
      builder: (_) => FullScreenImageViewer(
        images: stockDetailResult.pics!,
        initialIndex: currentIndex,
      ),
    );
  }
  void next(StockDetailResult stockDetailResult) {
    setState(() {
      currentIndex = (currentIndex + 1) % stockDetailResult.pics!.length;
    });
  }
  void prev(StockDetailResult stockDetailResult) {
    setState(() {
      currentIndex = (currentIndex - 1 + stockDetailResult.pics!.length) % stockDetailResult.pics!.length;
    });
  }
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<StockProvider>(
        create: (_) => StockProvider.initial(buildContext: context, from: "carDetailScreen",id: widget.carId),
        child: Consumer<StockProvider>(builder: (context, stockProvider, child) {
          final stockData=stockProvider.stockDetailResponse?.result;
          return Scaffold(
            backgroundColor: AppColors.blackColor,
            appBar: AppBar(
              elevation: 0,
              backgroundColor:AppColors.blackColor,
              leading:GestureDetector(
                onTap: (){
                  Navigator.pop(context);
                },
                child: Padding(
                  padding: AppSizes.padding5,
                  child: Icon(Icons.arrow_back_outlined, color: AppColors.whiteColor),
                ),
              ),
              centerTitle: true,
              // title: Text(stockData?.stockName??"",style: AppThemeStyles.whiteSemiBold24,maxLines: 1,overflow: TextOverflow.ellipsis),
            ),
            body: SafeArea(
              child: stockData==null?Shimmers.carListShimmer(scrollController):
              SingleChildScrollView(
                child: Padding(
                  padding:AppSizes.margin20_20_0_20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                                stockData.stockName??"",
                                style: AppThemeStyles.whiteBold24
                            ),
                          ),
                          SizedBox(width:AppSizes.twenty),
                          Text(
                              "\$${stockData.price??""}",
                              style: AppThemeStyles.whiteBold24
                          ),
                        ],
                      ),
                      SizedBox(height: AppSizes.ten),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,color:AppColors.whiteColor,
                            size: AppSizes.sixTeen,
                          ),
                          SizedBox(
                            width: AppSizes.five
                          ),
                          Expanded(
                            child: Text(
                                stockData.dealer?.fullAddress??"",
                                style: AppThemeStyles.whiteMedium16
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppSizes.twenty),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          CommonWidget().chip(stockData.year??"",AppImages().pngImages.calenderIcon),
                          CommonWidget().chip(stockData.mileage??"",AppImages().pngImages.pumpIcon),
                          CommonWidget().chip(stockData.color??"",AppImages().pngImages.carIcon),
                        ],
                      ),
                      SizedBox(height: AppSizes.twenty),
                      Text(
                          "About",
                          style: AppThemeStyles.whiteBold24
                      ),
                      SizedBox(height: AppSizes.ten),
                      HtmlWidget(
                        (stockData.about ?? "")
                            .split('\n\n')
                            .map(
                              (e) =>
                          '<div style="display:inline-block; white-space:normal;">'
                              '${e.replaceAll('\n', '<br>')}'
                              '</div><br/>',
                        )
                            .join(),
                        textStyle:AppThemeStyles.whiteMedium16
                      ),
                      // Text(
                      //     stockData.ocrRawText??"",
                      //     style: AppThemeStyles.whiteMedium16
                      // ),
                      if(stockData.stockFeatures!.isNotEmpty)
                      SizedBox(height: AppSizes.twenty),
                      if(stockData.stockFeatures!.isNotEmpty)
                      Text(
                          "More Info",
                          style: AppThemeStyles.whiteBold24
                      ),
                      if(stockData.stockFeatures!.isNotEmpty)
                      SizedBox(height: AppSizes.ten),
                      if(stockData.stockFeatures!.isNotEmpty)
                      Wrap(
                        spacing: 8,
                        runSpacing: 10,
                        children: (stockData.stockFeatures ?? [])
                            .map<Widget>(
                              (e) => CommonWidget().chipText(e.feature?.title ?? '') as Widget,
                        )
                            .toList(),
                      ),
                      SizedBox(
                        height: AppSizes.ten,
                      ),
                      Wrap(
                        spacing: 8,
                        runSpacing: 10,
                        children: (stockData.moreFeatures?.split(',') ?? []).map<Widget>(
                              (feature) {
                            return CommonWidget().chipText(feature.toString());
                          },
                        ).toList(),
                      ),
                      SizedBox(height: AppSizes.twenty),
                      Text(
                          "Car Images",
                          style: AppThemeStyles.whiteBold24
                      ),
                      SizedBox(height: AppSizes.ten),
                      Container(
                        height: AppSizes.twoHundred,
                        decoration: BoxDecoration(
                            color: AppColors.darkGrayColor,
                            borderRadius: BorderRadius.circular(AppSizes.ten)
                        ),
                        child: GestureDetector(
                          onTap:() =>openFullPreview(stockData),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: CachedNetworkImage(
                                    imageUrl: stockData.pics![currentIndex].url??"",
                                    fit: BoxFit.cover,
                                    height: 220,
                                    width: double.infinity,
                                    placeholder: (context, url) {
                                      return Shimmer.fromColors(
                                          baseColor: Colors.grey.withOpacity(0.2),
                                          highlightColor: Colors.grey.withOpacity(0.5),
                                          period: const Duration(seconds: 2),
                                          child:SizedBox(
                                            height: 220,
                                            width: double.infinity,
                                          )
                                      );
                                    },
                                    errorWidget: (context, url, error){
                                      return SizedBox(
                                        height: 220,
                                        width: double.infinity,
                                      );
                                    }
                                ),
                                // child: Image.network(
                                //     stockData.pics![currentIndex].url??"",
                                //     height: 220,
                                //     width: double.infinity,
                                //     fit: BoxFit.cover
                                // ),
                              ),
                              Positioned(
                                left: 12,
                                child: InkWell(
                                  onTap:()=>prev(stockData),
                                  borderRadius: BorderRadius.circular(30),
                                  child:Container(
                                    height: 35,
                                    width: 35,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.85),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(Icons.chevron_left, color: Colors.black),
                                  ),
                                ),
                              ),
                              Positioned(
                                right: 12,
                                child:InkWell(
                                  onTap: ()=>next(stockData),
                                  borderRadius: BorderRadius.circular(30),
                                  child: Container(
                                    height: 35,
                                    width: 35,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.85),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(Icons.chevron_right, color: Colors.black),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: AppSizes.thirty),
                      Container(
                        padding: AppSizes.padding20,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            color: AppColors.whiteColor.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(AppSizes.ten)
                        ),
                        child:Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 30,
                                  backgroundColor:Colors.grey.withOpacity(0.5),
                                  child: ClipOval(
                                    child: CachedNetworkImage(
                                      imageUrl:stockData.dealer?.image?.url??"",
                                      fit: BoxFit.cover,
                                      width: 80,
                                      height: 80,
                                      placeholder: (context, url) => Shimmer.fromColors(
                                        baseColor: Colors.grey.withOpacity(0.2),
                                        highlightColor: Colors.grey.withOpacity(0.5),
                                        period: const Duration(seconds: 2),
                                        child:CircleAvatar(
                                          backgroundColor: Colors.grey.withOpacity(0.5),
                                          radius: 40,
                                        ),
                                      ),
                                      errorWidget: (context, url, error) => CircleAvatar(
                                        backgroundColor: AppColors.greyColor,
                                        radius: 40,
                                        child:Icon(
                                          Icons.person,
                                          color: AppColors.blackColor.withOpacity(0.7),
                                          size: AppSizes.twentyFive,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                // ClipRRect(
                                //   borderRadius: BorderRadius.all(Radius.circular(100)),
                                //   child: CircleAvatar(
                                //     radius: 30,
                                //     backgroundColor:AppColors.blackColor.withOpacity(0.5),
                                //   ),
                                // ),
                                SizedBox(
                                  width: AppSizes.ten,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(CommonWidget().capitalizeFirst(stockData.dealer?.name??""), style: AppThemeStyles.blackSemiBold20),
                                    Text("SalePerson", style: AppThemeStyles.blackMedium16),
                                  ],
                                )
                              ],
                            ),
                            SizedBox(height: AppSizes.fifTeen),
                            SizedBox(
                              height: AppSizes.fifty,
                              child: CommonWidget.commonButton(
                                  buttonName: "Send Message",
                                  buttonColor: AppColors.blackColor,
                                  textBlackColor: false,
                                  borderRadius: 5,
                                  onTap: () {
                                    showChooseThemeDialog(
                                      stockId: stockData.id.toString(),
                                      salePerson: stockData.dealer?.name.toString()??""
                                    );
                                  }
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }));

  }

  void showChooseThemeDialog({required String stockId,required String salePerson}) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return ContactFormPop(
          stockId: stockId,
          salePerson: salePerson,
        );
      },
    );
  }
}


