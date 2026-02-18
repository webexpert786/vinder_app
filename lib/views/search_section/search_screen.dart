import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vinder_carlising_app/app_constants/app_colors.dart';
import 'package:vinder_carlising_app/app_constants/app_sizes.dart';
import 'package:vinder_carlising_app/app_constants/app_theme_styles.dart';
import '../../api_service/api_response/search_list_response.dart';
import '../../app_routes/app_routes.dart';
import '../../app_utils/common_widgets/common_widget.dart';
import '../../app_utils/shimmers.dart';
import '../../provider/dashboard_provider.dart';


class FindYourCarScreen extends StatefulWidget {
  const FindYourCarScreen({super.key});

  @override
  State<FindYourCarScreen> createState() => _FindYourCarScreenState();
}

class _FindYourCarScreenState extends State<FindYourCarScreen> {
  // final Map<String, bool> features = {
  //   "All-Wheel Drive": true,
  //   "Autopilot": true,
  //   "Leather Seats": true,
  //   "Sunroof": false,
  //   "Android Auto": false,
  //   "Keyleass entry": false,
  // };

  DashboardProvider? dashBoardProvider;
  ScrollController scrollController=ScrollController();
  Map<int, bool> selectedFeatures = {};
  TextEditingController searchController=TextEditingController();

  @override
  Widget build(BuildContext context) {
    dashBoardProvider = Provider.of<DashboardProvider>(context);
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: AppColors.blackColor,
        title: Text(
            "Find Your Car",
            style: AppThemeStyles.whiteSemiBold20
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: AppSizes.padding20,
        child: Column(
          children: [
            searchBar(),
            Expanded(
              child: SingleChildScrollView(
                child:dashBoardProvider?.searchListResponse?.result == null
                    ? Padding(
                  padding: EdgeInsets.only(
                    top: 20
                  ),
                  child: Shimmers.carListShimmer(scrollController),
                )
                    : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: AppSizes.twenty),
                    recentSearch(),
                    if(dashBoardProvider!.searchListResponse!.result!.recentSearch!.isNotEmpty)
                    SizedBox(height: AppSizes.twenty),
                    Text(
                        "Must -Have Features",
                        style: AppThemeStyles.whiteSemiBold20
                    ),
                    SizedBox(height: AppSizes.twenty),
                    dashBoardProvider!.featureList!.isEmpty
                        ? Text("No Features Found", style: AppThemeStyles.whiteMedium16)
                        : Column(
                      children:  dashBoardProvider!.featureList!.map((feature) {
                        selectedFeatures.putIfAbsent(feature.id ?? 0, () => false);
                        return featureTileDynamic(feature);
                      }).toList(),
                    ),
                    // ...features.entries.map(featureTile),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar:Container(
        margin: EdgeInsets.only(
            top: 20, bottom: 20
        ),
        padding: EdgeInsets.only(
            left: 20, right: 20
        ),
        height: AppSizes.fifty,
        child: CommonWidget.commonButton(
            buttonName: "FIND VEHICLE",
            textStyle: searchController.text.isEmpty && !selectedFeatures.containsValue(true)
                ?AppThemeStyles.white05Bold18:AppThemeStyles.blackBold18,
            buttonColor:searchController.text.isEmpty && !selectedFeatures.containsValue(true)
            ?AppColors.whiteColor.withOpacity(0.5): AppColors.whiteColor,
            textBlackColor: true,
            borderRadius: 5,
            onTap: () async {
              if(searchController.text.isNotEmpty || selectedFeatures.containsValue(true)){
                List<String> selectedFeatureIds = selectedFeatures.entries
                    .where((entry) => entry.value == true)
                    .map((entry) => entry.key.toString())
                    .toList();
                String features = selectedFeatureIds.join(',');
                Map dataValue={
                  "dealer_id":dashBoardProvider!.dealerId.toString(),
                  "device_id":await CommonWidget().getDeviceId(),
                  "search_text":searchController.text,
                  "features":features
                };
                debugPrint("dataValue..$dataValue");
                dashBoardProvider!.getScanStockData(dataValue,"search",(){
                  searchController.clear();
                  Map dataValue={
                    "stockListResponse":dashBoardProvider!.searchStockListResponse
                  };
                  debugPrint("dataValue..$dataValue");
                  Navigator.pushNamed(context, RouteNames.searchCarListingScreen,arguments: dataValue).then((v) async {
                    Map searchDataValue={
                      "dealer_id":dashBoardProvider!.dealerId.toString(),
                      "device_id":await CommonWidget().getDeviceId()
                    };
                    debugPrint("searchDataValue..$searchDataValue");
                    dashBoardProvider!.stockSearchApi(searchDataValue);
                  });
                });
              }

            }
        ),
      ),
    );
  }


  Widget searchBar() {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey.shade900,
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.08),
            blurRadius: 18,
          )
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal:0),
      child: Row(
        children: [
          Expanded(
            child: CommonWidget().getTextField(
                fillColor: AppColors.blackColor,
                borderColor: AppColors.whiteColor,
                autofillHints: [AutofillHints.name],
                controller: searchController,
                hintText:"Search",
                context: context,
                borderRadius: AppSizes.ten,
                hintTextStyle:AppThemeStyles.whiteRegular16,
              textStyle: AppThemeStyles.whiteMedium18,
              suffixIcon: searchController.text.isEmpty?Icon(Icons.search, color: AppColors.whiteColor):GestureDetector(
                onTap: (){
                  searchController.clear();
                  setState(() {

                  });
                },
                  child: Icon(Icons.clear, color: AppColors.whiteColor)),
              onChanged: (v) async {
                  setState(() {

                  });
                // Map dataValue={
                //   "dealer_id":dashBoardProvider!.dealerId.toString(),
                //   "device_id":await CommonWidget().getDeviceId(),
                //   "search_text":v
                // };
                // debugPrint("dataValue..$dataValue");
                // dashBoardProvider!.getScanStockData(dataValue,"search");
              }
            )
            // child: Text(
            //   "E.g, ‘Eco-friendly SUV under \$40k’",
            //   style: AppThemeStyles.whiteMedium16,
            // ),
          )
        ],
      ),
    );
  }

  Widget recentSearch() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if(dashBoardProvider!.searchListResponse!.result!.recentSearch!.isNotEmpty)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
                "Try recent search",
                style: AppThemeStyles.whiteSemiBold20
            ),
            GestureDetector(
              onTap: (){
                dashBoardProvider!.clearSearchApi();
              },
              child: Text(
                  "Clear All",
                  style: AppThemeStyles.redMedium18
              ),
            ),
          ],
        ),
        if(dashBoardProvider!.searchListResponse!.result!.recentSearch!.isNotEmpty)
        const SizedBox(height: 12),
        if(dashBoardProvider!.searchListResponse!.result!.recentSearch!.isNotEmpty)
        SizedBox(
          height: AppSizes.forty,
          child: ListView.builder(
            itemCount: dashBoardProvider?.searchListResponse?.result?.recentSearch?.length,
            shrinkWrap: true, scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return chip(dashBoardProvider?.searchListResponse?.result?.recentSearch?[index].search??"");
            },
          ),
        ),
      ],
    );
  }

  Widget chip(String text) {
    return GestureDetector(
      onTap: (){
        searchController.text=text;
        setState(() {

        });
      },
      child: Container(
        margin: EdgeInsets.only(
            right: 10
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: AppColors.whiteColor.withOpacity(0.5)),
        ),
        child: Text(
            text,
            style: AppThemeStyles.whiteMedium16
        ),
      ),
    );
  }

  Widget featureTileDynamic(Features feature) {
    int featureId = feature.id ?? 0;
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade800),
      ),
      child: CheckboxListTile(
        value: selectedFeatures[featureId] ?? false,
        onChanged: (val) {
          setState(() {
            selectedFeatures[featureId] = val ?? false;
          });
          print("selectedFeatures....$selectedFeatures");
        },
        activeColor: Colors.white,
        checkColor: Colors.black,
        side: const BorderSide(
          color: Colors.white,
          width: 1.5,
        ),

        title: Text(
          feature.title ?? "",
          style: const TextStyle(color: Colors.white),
        ),
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
      ),
    );
  }

// Widget featureTile(MapEntry<String, bool> entry) {
  //   return Container(
  //     margin: const EdgeInsets.only(bottom: 14),
  //     decoration: BoxDecoration(
  //       borderRadius: BorderRadius.circular(14),
  //       border: Border.all(color: Colors.grey.shade800),
  //     ),
  //     child: CheckboxListTile(
  //       value: entry.value,
  //       onChanged: (val) {
  //         setState(() => features[entry.key] = val!);
  //       },
  //       activeColor: Colors.white,
  //       checkColor: Colors.black,
  //       title: Text(
  //         entry.key,
  //         style: const TextStyle(color: Colors.white),
  //       ),
  //       controlAffinity: ListTileControlAffinity.leading,
  //       contentPadding: const EdgeInsets.symmetric(horizontal: 12),
  //     ),
  //   );
  // }
}