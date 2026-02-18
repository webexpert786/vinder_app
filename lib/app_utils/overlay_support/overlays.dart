// import 'package:flutter/material.dart';
// import '../../app_constants/app_colors.dart';
// import '../../app_constants/app_sizes.dart';
// import 'overlay_widget.dart';
//
// toast(String msg) async {
//   OverlayState state = keyFinder.currentState!.overlayState!;
//   final entry = OverlayEntry(
//       builder: (context) {
//         return Positioned(
//           right: 0,
//           top: 100,
//           child: Card(
//             color: AppColors.whiteColor,
//             elevation: 4,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
//             child: ConstrainedBox(
//               constraints: const BoxConstraints(maxWidth: 300),
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: AppColors.whiteColor,
//                   borderRadius: BorderRadius.circular(AppSizes.two)
//                 ),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Container(
//                       height: 48,
//                       width: 8,
//                       decoration:  BoxDecoration(
//                           color: AppColors.primaryColor,
//                           borderRadius:
//                               const BorderRadius.horizontal(right: Radius.circular(8))),
//                     ),
//                     Flexible(
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 24, vertical: 8),
//                         child: Text(
//                           msg,
//                           style: const TextStyle(
//                               fontSize: 15,
//                               color: Colors.black,
//                               fontWeight: FontWeight.bold),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//       opaque: false,
//       maintainState: true
//   );
//   state.insert(entry);
//   await Future.delayed(const Duration(seconds: 2));
//   entry.remove();
// }
//

import 'package:flutter/material.dart';
import '../../app_constants/app_colors.dart';
import '../../app_constants/app_theme_styles.dart';
import 'overlay_widget.dart';

toast(String msg) async {
  OverlayState state = keyFinder.currentState!.overlayState!;

  final position = ValueNotifier<double>(-1);
  final opacity = ValueNotifier<double>(0);

  late OverlayEntry entry;

  entry = OverlayEntry(
    builder: (context) {
      return Positioned(
        right: 0,
        top: 100,
        child: ValueListenableBuilder<double>(
          valueListenable: position,
          builder: (context, pos, child) {
            return ValueListenableBuilder<double>(
              valueListenable: opacity,
              builder: (context, op, child) {
                return AnimatedSlide(
                  duration: const Duration(milliseconds: 300),
                  offset: Offset(0, pos),
                  curve: Curves.easeOut,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 300),
                    opacity: op,
                    child: Card(
                      color: AppColors.whiteColor,
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 300),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              height: 48,
                              width: 8,
                              decoration:BoxDecoration(
                                color: AppColors.primaryColor,
                                borderRadius: BorderRadius.horizontal(
                                  right: Radius.circular(8),
                                ),
                              ),
                            ),
                            Flexible(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 8,
                                ),
                                child: Text(
                                  msg,
                                  style: AppThemeStyles.blackSemiBold16,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      );
    },
  );

  state.insert(entry);

  await Future.delayed(const Duration(milliseconds: 10));
  position.value = 0;
  opacity.value = 1;

  await Future.delayed(const Duration(seconds: 2));

  position.value = -1;
  opacity.value = 0;

  await Future.delayed(const Duration(milliseconds: 300));

  entry.remove();
}

