import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:swipe_cards/swipe_cards.dart';
import 'package:vinder_carlising_app/app_utils/shimmers.dart';
import 'package:vinder_carlising_app/views/home_section/car_model.dart';
import 'package:vinder_carlising_app/views/home_section/car_story_card.dart';
import '../../app_constants/app_colors.dart';
import '../../app_constants/app_images.dart';
import '../../app_utils/common_widgets/common_widget.dart';
import '../../provider/dashboard_provider.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ScrollController scrollController=ScrollController();
  DashboardProvider? dashBoardProvider;

  @override
  Widget build(BuildContext context) {
    dashBoardProvider = Provider.of<DashboardProvider>(context);
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(child:dashBoardProvider?.stockListResponse?.result==null?Shimmers.carListShimmer(scrollController):
      dashBoardProvider!.stockListResponse!.result!.isEmpty?RefreshIndicator(
          color: AppColors.primaryColor,
          onRefresh: () async {
            Map dataValue={
              "dealer_id":dashBoardProvider!.dealerId.toString(),
              "device_id":await CommonWidget().getDeviceId(),
              "search_text":""
            };
            debugPrint("dataValue..$dataValue");
            dashBoardProvider!.getScanStockData(dataValue,"home",(){

            });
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
                      AppImages().pngImages.noSearchFound
                  )
              ),
            ],
          )
      ):
        SwipeCards(
            key: ValueKey(dashBoardProvider!.swipeItems?.length),
          matchEngine: dashBoardProvider!.matchEngine!,
          itemBuilder: (context, index) {
            return CarStoryCard(car: dashBoardProvider!.stockListResponse!.result![index]);
          },
          onStackFinished: () async {
            debugPrint("No more cars");
            Map dataValue={
              "dealer_id":dashBoardProvider!.dealerId.toString(),
              "device_id":await CommonWidget().getDeviceId(),
              "search_text":""
            };
            debugPrint("dataValue..$dataValue");
            dashBoardProvider!.getScanStockData(dataValue,"home",(){

            });
          },
          upSwipeAllowed: false,
          fillSpace: true
        ),
      ),
    );
  }
}