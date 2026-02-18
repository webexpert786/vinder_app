import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vinder_carlising_app/app_constants/app_colors.dart';
import 'package:vinder_carlising_app/views/home_section/car_detail.dart';
import '../../api_service/api_response/stock_list_response.dart';


class CarStoryCard extends StatefulWidget {
  final StockResult car;
  const CarStoryCard({super.key, required this.car});

  @override
  State<CarStoryCard> createState() => _CarStoryCardState();
}

// class _CarStoryCardState extends State<CarStoryCard> {
//   // final PageController _storyController = PageController();
//   // int storyIndex = 0;
//
//   final PageController _storyController = PageController();
//   int storyIndex = 0;
//   Timer? storyTimer;
//
//   @override
//   void initState() {
//     super.initState();
//     startStoryAutoPlay();
//   }
//
//   void startStoryAutoPlay() {
//     storyTimer?.cancel();
//     storyTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
//       if (!mounted) return;
//       if (storyIndex < widget.car.pics!.length - 1) {
//         _storyController.nextPage(
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.easeOut,
//         );
//       } else {
//         timer.cancel();
//       }
//     });
//   }
//
//   @override
//   void dispose() {
//     storyTimer?.cancel();
//     _storyController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return ClipRRect(
//       child: GestureDetector(
//         behavior: HitTestBehavior.opaque,
//         onTapUp: (details) {
//           final width = MediaQuery.of(context).size.width;
//           if (details.localPosition.dx < width / 2) {
//             if (storyIndex > 0) {
//               _storyController.previousPage(
//                 duration: const Duration(milliseconds: 250),
//                 curve: Curves.easeOut,
//               );
//             }
//           } else {
//             if (storyIndex < widget.car.pics!.length - 1) {
//               _storyController.nextPage(
//                 duration: const Duration(milliseconds: 250),
//                 curve: Curves.easeOut,
//               );
//             }
//           }
//         },
//         child: Stack(
//           children: [
//             PageView.builder(
//               controller: _storyController,
//               physics: const NeverScrollableScrollPhysics(),
//               itemCount: widget.car.pics?.length,
//               onPageChanged: (i) => setState(() => storyIndex = i),
//               itemBuilder: (_, index) {
//                 return CachedNetworkImage(
//                     imageUrl:widget.car.pics?[index].url??"",
//                     fit: BoxFit.cover,
//                     placeholder: (context, url) {
//                       return Shimmer.fromColors(
//                           baseColor: Colors.grey.withOpacity(0.2),
//                           highlightColor: Colors.grey.withOpacity(0.5),
//                           // baseColor: Colors.grey.withOpacity(0.2),
//                           // highlightColor: Colors.grey.withOpacity(0.5),
//                           period: const Duration(seconds: 2),
//                           child:Container(
//                             color: AppColors.blackColor,
//                           )
//                       );
//                     },
//                     errorWidget: (context, url, error){
//                       return Container(
//                         color: AppColors.blackColor,
//                       );
//                     }
//                 );
//                 // return Image.network(
//                 //   widget.car.pics![index].url??"",
//                 //   fit: BoxFit.cover,
//                 // );
//               },
//             ),
//             Container(
//               decoration: BoxDecoration(
//                 gradient:LinearGradient(
//                   begin:Alignment.bottomCenter,
//                   end: Alignment.topCenter,
//                   colors: [
//                     Colors.black.withOpacity(0.9),
//                     Colors.transparent
//                   ],
//                 ),
//               ),
//             ),
//             Positioned(
//               top: 16,
//               left: 16,
//               right: 16,
//               child: Row(
//                 children:List.generate(
//                   widget.car.pics!.length,
//                       (index) => Expanded(
//                     child: Container(
//                       margin: const EdgeInsets.symmetric(horizontal: 4),
//                       height: 3,
//                       decoration: BoxDecoration(
//                         color: index <= storyIndex
//                             ? Colors.white
//                             : Colors.white.withOpacity(0.3),
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             Positioned(
//               bottom: 24,
//               left: 16,
//               right: 16,
//               child: CarDetails(car: widget.car),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class _CarStoryCardState extends State<CarStoryCard> {
  final PageController _storyController = PageController();
  int storyIndex = 0;
  Timer? storyTimer;

  bool isImageLoaded = false;

  // @override
  // void initState() {
  //   super.initState();
  //   startStoryAutoPlay();
  // }
  //
  // void startStoryAutoPlay() {
  //   storyTimer?.cancel();
  //   storyTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
  //     if (!mounted) return;
  //     if (storyIndex < widget.car.pics!.length - 1) {
  //       _storyController.nextPage(
  //         duration: const Duration(milliseconds: 300),
  //         curve: Curves.easeOut,
  //       );
  //     } else {
  //       timer.cancel();
  //     }
  //   });
  // }
  //
  // @override
  // void dispose() {
  //   storyTimer?.cancel();
  //   _storyController.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapUp: (details) {
          final width = MediaQuery.of(context).size.width;
          if (details.localPosition.dx < width / 2) {
            if (storyIndex > 0) {
              _storyController.previousPage(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOut,
              );
            }
          } else {
            if (storyIndex < widget.car.pics!.length - 1) {
              _storyController.nextPage(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOut,
              );
            }
          }
        },
        child: Stack(
          children: [
            Container(color: Colors.black),

            PageView.builder(
              controller: _storyController,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.car.pics?.length ?? 0,
              onPageChanged: (i) {
                setState(() {
                  storyIndex = i;
                  isImageLoaded = false;
                });
              },
              itemBuilder: (_, index) {
                return CachedNetworkImage(
                  imageUrl: widget.car.pics?[index].url ?? "",
                  fit: BoxFit.cover,
                  imageBuilder: (context, imageProvider) {
                    if (!isImageLoaded) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        if (mounted) {
                          setState(() => isImageLoaded = true);
                        }
                      });
                    }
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
                        // baseColor: Colors.grey.withOpacity(0.2),
                        // highlightColor: Colors.grey.withOpacity(0.5),
                        period: const Duration(seconds: 2),
                        child:Container(
                          color: AppColors.blackColor,
                        )
                    );
                  },
                  errorWidget: (context, url, error) {
                    return Container(color: Colors.black);
                  },
                );
              },
            ),
            // if (!isImageLoaded)
            //   Container(
            //     color: Colors.black,
            //   ),
            if (isImageLoaded) ...[
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withOpacity(0.9),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),

              Positioned(
                top: 16,
                left: 16,
                right: 16,
                child: Row(
                  children: List.generate(
                    widget.car.pics!.length,
                        (index) => Expanded(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 3,
                        decoration: BoxDecoration(
                          color: index <= storyIndex
                              ? Colors.white
                              : Colors.white.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              Positioned(
                bottom: 24,
                left: 16,
                right: 16,
                child: CarDetails(car: widget.car),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
