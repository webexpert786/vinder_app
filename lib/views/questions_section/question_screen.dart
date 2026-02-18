// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:vinder_carlising_app/app_constants/app_colors.dart';
// import 'package:vinder_carlising_app/app_constants/app_sizes.dart';
// import 'package:vinder_carlising_app/app_constants/app_theme_styles.dart';
// import '../../app_utils/shimmers.dart';
// import '../../provider/quiz_provider.dart';
//
// class QuestionScreen extends StatefulWidget {
//   const QuestionScreen({super.key});
//
//   @override
//   State<QuestionScreen> createState() => _QuestionScreenState();
// }
//
// class _QuestionScreenState extends State<QuestionScreen> {
//   int selectedIndex = 1;
//   ScrollController scrollController=ScrollController();
//   final List<String> options = [
//     "Sporty",
//     "Adventurous",
//     "Classic",
//     "Family"
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider<QuizProvider>(
//         create: (_) => QuizProvider.initial(buildContext: context, from: "questionScreen"),
//         child: Consumer<QuizProvider>(builder: (context, quizProvider, child) {
//           final quizData=quizProvider.quizListResponse?.result;
//           return Scaffold(
//             backgroundColor:AppColors.blackColor,
//             body:SafeArea(
//               child: Container(
//                 decoration: BoxDecoration(
//                   gradient: RadialGradient(
//                     center: Alignment.topCenter,
//                     radius: 2,
//                     colors: [
//                       Color(0xFF000000),
//                       Color(0xFF2B2B2B).withOpacity(0.8)
//                     ],
//                   ),
//                 ),
//                 child: Column(
//                   children: [
//                     topBar(),
//                      Expanded(
//                       child:quizData == null
//                           ? Shimmers.quizListShimmer(scrollController)
//                           :  Center(
//                         child: Container(
//                           margin: AppSizes.padding20,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(5),
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(15),
//                             child:background(),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         }));
//
//   }
//   Widget background() {
//     return Container(
//       padding: AppSizes.padding20,
//       decoration: BoxDecoration(
//         gradient: RadialGradient(
//           center: Alignment.topCenter,
//           radius: 1.3,
//           colors: [
//             Color(0xFF2B2B2B).withOpacity(0.8),
//             Color(0xFF000000)
//           ],
//         ),
//       ),
//       child: Column(
//         children: [
//           questionCard(),
//           SizedBox(height: AppSizes.twentyFive),
//           ...List.generate(options.length, optionTile),
//         ],
//       ),
//     );
//   }
//
//   Widget topBar() {
//     return AppBar(
//       backgroundColor: AppColors.blackColor,
//       leading: GestureDetector(
//         onTap: (){
//           Navigator.pop(context);
//         },
//         child: Container(
//           height: 20,
//           width: 20,
//           margin: AppSizes.padding10,
//           decoration: BoxDecoration(
//             color: Colors.white,
//             shape: BoxShape.circle,
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.4),
//                 blurRadius: 8,
//               ),
//             ],
//           ),
//           child: const Icon(Icons.arrow_back_ios_new_outlined, color: Colors.black),
//         ),
//       ),
//       title:const Text(
//         "Question 2/10",
//         style: TextStyle(
//           color: Colors.white,
//           fontSize: 20,
//           fontWeight: FontWeight.w600,
//         ),
//       ),
//       centerTitle: true,
//     );
//   }
//
//   Widget questionCard() {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(10),
//       child: BackdropFilter(
//         filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
//         child: Container(
//           height: 200,
//           decoration: BoxDecoration(
//             color: Colors.white.withOpacity(0.06),
//             borderRadius: BorderRadius.circular(10),
//             // boxShadow: [
//             //   BoxShadow(
//             //     color:AppColors.blackColor,
//             //     blurRadius: 30,
//             //     offset: const Offset(0, 1),
//             //   ),
//             // ],
//           ),
//           child: Center(
//             child: Text(
//               "Why are you\nselling the car?",
//               textAlign: TextAlign.center,
//               style: AppThemeStyles.whiteSemiBold24
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget optionTile(int index) {
//     final bool selected = selectedIndex == index;
//     return GestureDetector(
//       onTap: () => setState(() => selectedIndex = index),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(vertical: 8),
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 280),
//           height: 64,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(10),
//             color: selected ? AppColors.darkTealColor : Colors.white.withOpacity(0.05),
//             border: Border.all(
//               color: selected
//                   ? AppColors.darkSkyColor
//                   : Colors.white.withOpacity(0.08),
//             ),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.only(
//               left: 20,right: 20
//             ),
//             child: Row(
//               children: [
//                 Text(
//                   String.fromCharCode(65 + index),
//                   style:AppThemeStyles.whiteSemiBold18
//                 ),
//                 const SizedBox(width: 18),
//                 Expanded(
//                   child: Center(
//                     child:Text(
//                       options[index],
//                         style: AppThemeStyles.whiteMedium18
//                     ),
//                   ),
//                 ),
//                 Icon(
//                   selected
//                       ? Icons.check_circle
//                       : Icons.radio_button_unchecked,
//                   color: selected
//                       ? AppColors.darkSkyColor
//                       : Colors.white38
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vinder_carlising_app/app_constants/app_colors.dart';
import 'package:vinder_carlising_app/app_constants/app_sizes.dart';
import 'package:vinder_carlising_app/app_constants/app_theme_styles.dart';
import 'package:vinder_carlising_app/app_utils/overlay_support/overlays.dart';
import '../../api_service/api_response/quiz_list_response.dart';
import '../../app_routes/app_routes.dart';
import '../../app_utils/common_widgets/common_widget.dart';
import '../../app_utils/shimmers.dart';
import '../../provider/quiz_provider.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  int currentQuestionIndex = 0;
  final Map<int, int> selectedAnswers = {};
  final ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => QuizProvider.initial(
        buildContext: context,
        from: "questionScreen",
      ),
      child: Consumer<QuizProvider>(
        builder: (context, quizProvider, child) {
          final quizList = quizProvider.quizListResponse?.result;

          return Scaffold(
            backgroundColor: AppColors.blackColor,
            body: SafeArea(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.topCenter,
                    radius: 2,
                    colors: [
                      Color(0xFF000000),
                      Color(0xFF2B2B2B),
                    ],
                  ),
                ),
                child: Column(
                  children: [
                    topBar(quizList?.length ?? 0),
                    Expanded(
                      child: quizList == null
                          ? Shimmers.quizListShimmer(scrollController)
                          : Center(
                        child: Container(
                          margin: AppSizes.padding20,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: background(quizList),
                          ),
                        ),
                      ),
                    ),
                    if (quizList != null)
                      Padding(
                        padding: AppSizes.padding20,
                        child: nextButton(quizList,quizProvider),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  PreferredSizeWidget topBar(int total) {
    return AppBar(
      backgroundColor: AppColors.blackColor,
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: AppSizes.padding10,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.arrow_back_ios_new_outlined,
              color: Colors.black),
        ),
      ),
      title: Text(
        "Question ${currentQuestionIndex + 1}/$total",
        style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600),
      ),
      centerTitle: true,
    );
  }

  Widget background(List<QuizResult> quizList) {
    final quiz = quizList[currentQuestionIndex];
    return Container(
      padding: AppSizes.padding20,
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topCenter,
          radius: 1.3,
          colors: [
            Color(0xFF2B2B2B),
            Color(0xFF000000),
          ],
        ),
      ),
      child: Column(
        children: [
          questionCard(quiz.question ?? ""),
          SizedBox(height: AppSizes.twentyFive),
          ...List.generate(
            quiz.options?.length ?? 0,
                (index) => optionTile(
              questionIndex: currentQuestionIndex,
              optionIndex: index,
              option: quiz.options![index],
            ),
          ),
        ],
      ),
    );
  }

  Widget questionCard(String question) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
        child: Container(
          height: 200,
          padding: EdgeInsets.only(
            left: 20,right: 20
          ),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.06),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              question,
              textAlign: TextAlign.center,
              style: AppThemeStyles.whiteSemiBold24,
            ),
          ),
        ),
      ),
    );
  }

  Widget optionTile({
    required int questionIndex,
    required int optionIndex,
    required Options option,
  }) {
    final bool selected = selectedAnswers[questionIndex] == optionIndex;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedAnswers[questionIndex] = optionIndex;
        });
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 280),
          height: 64,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: selected
                ? AppColors.darkTealColor
                : Colors.white.withOpacity(0.05),
            border: Border.all(
              color: selected
                  ? AppColors.darkSkyColor
                  : Colors.white.withOpacity(0.08),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Text(
                  String.fromCharCode(65 + optionIndex),
                  style: AppThemeStyles.whiteSemiBold18,
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Center(
                    child: Text(
                      option.option ?? "",
                      style: AppThemeStyles.whiteMedium18,
                    ),
                  ),
                ),
                Icon(
                  selected
                      ? Icons.check_circle
                      : Icons.radio_button_unchecked,
                  color: selected
                      ? AppColors.darkSkyColor
                      : Colors.white38,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Widget nextButton(List<QuizResult> quizList,QuizProvider quizProvider) {
    final bool isLastQuestion =
        currentQuestionIndex == quizList.length - 1;
    return SizedBox(
      width: double.infinity,
      height: AppSizes.fifty,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor:selectedAnswers.containsKey(currentQuestionIndex)? AppColors.whiteColor: AppColors.whiteColor.withOpacity(0.5),
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        onPressed: () async {
          if (!selectedAnswers.containsKey(currentQuestionIndex)) {
            toast("Please select an option");
            return;
          }
          if (currentQuestionIndex == quizList.length - 1) {
            List<Map<String, dynamic>> responses = [];
            selectedAnswers.forEach((questionIndex, optionIndex) {
              responses.add({
                "quiz_id": questionIndex + 1,
                "option_id": optionIndex + 1,
              });
            });
            Map<String, dynamic> dataValue = {
              "device_id": await CommonWidget().getDeviceId(),
              "responses": responses,
            };
            debugPrint("dataValue: $dataValue");
            quizProvider.quizStoreApi(dataValue, () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                RouteNames.customTabScreen,
                    (route) => false,
              );
            });
          } else {
            setState(() {
              currentQuestionIndex++;
            });
          }
        },
        child: Center(
          child: Text(
              isLastQuestion ? "Submit" : "Next",
              style:selectedAnswers.containsKey(currentQuestionIndex)? AppThemeStyles.blackSemiBold18: AppThemeStyles.black05SemiBold18
          ),
        ),
      ),
    );
  }


// Widget nextButton(List<QuizResult> quizList) {
  //   final bool isLastQuestion =
  //       currentQuestionIndex == quizList.length - 1;
  //   return SizedBox(
  //     width: double.infinity,
  //     height: AppSizes.fifty,
  //     child: ElevatedButton(
  //       style: ElevatedButton.styleFrom(
  //         backgroundColor: Colors.white,
  //         foregroundColor: Colors.black,
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(5),
  //         ),
  //       ),
  //       onPressed: (){
  //         if (!selectedAnswers.containsKey(currentQuestionIndex)) {
  //           toast("Please select an option");
  //           return;
  //         }
  //         if (currentQuestionIndex < quizList.length - 1) {
  //           setState(() {
  //             currentQuestionIndex++;
  //           });
  //         } else {
  //           debugPrint("User Answers: $selectedAnswers");
  //         }
  //       },
  //       child: Center(
  //         child: Text(
  //             isLastQuestion ? "Submit" : "Next",
  //             style:AppThemeStyles.blackSemiBold18
  //         ),
  //       ),
  //     ),
  //   );
  // }
}
