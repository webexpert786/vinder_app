import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../api_service/api_response/stock_detail_response.dart';
import '../../app_constants/app_colors.dart';

class FullScreenImageViewer extends StatefulWidget {
  final List<StockPics> images;
  final int initialIndex;

  const FullScreenImageViewer({
    super.key,
    required this.images,
    required this.initialIndex,
  });

  @override
  State<FullScreenImageViewer> createState() =>
      _FullScreenImageViewerState();
}

class _FullScreenImageViewerState
    extends State<FullScreenImageViewer> {
  late int currentIndex;

  @override
  void initState() {
    currentIndex = widget.initialIndex;
    super.initState();
  }

  void next() {
    setState(() {
      currentIndex =
          (currentIndex + 1) % widget.images.length;
    });
  }

  void prev() {
    setState(() {
      currentIndex =
          (currentIndex - 1 + widget.images.length) %
              widget.images.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          Center(
            child:CachedNetworkImage(
                imageUrl:widget.images[currentIndex].url??"",
                fit: BoxFit.contain,
                width: double.infinity,
                placeholder: (context, url) {
                  return Shimmer.fromColors(
                      baseColor: Colors.grey.withOpacity(0.2),
                      highlightColor: Colors.grey.withOpacity(0.5),
                      period: const Duration(seconds: 2),
                      child:SizedBox(
                        width: double.infinity,
                      )
                  );
                },
                errorWidget: (context, url, error){
                  return SizedBox(
                    width: double.infinity,
                  );
                }
            ),
            // child: Image.network(
            //   widget.images[currentIndex].url??"",
            //   width: double.infinity,
            //   // height: 280,
            //   fit: BoxFit.contain,
            // ),
          ),
          Positioned(
            top: 50,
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
          Positioned(
            left: 20,
            top: MediaQuery.of(context).size.height / 2 - 20,
            child:  InkWell(
              onTap: prev,
              borderRadius: BorderRadius.circular(30),
              child: Container(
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
            right: 20,
            top: MediaQuery.of(context).size.height / 2 - 20,
            child:InkWell(
              onTap: next,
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
    );
  }
}
