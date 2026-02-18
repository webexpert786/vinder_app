import 'package:flutter/material.dart';
import 'package:vinder_carlising_app/app_constants/app_colors.dart';
import '../../app_constants/app_sizes.dart';


// ignore: must_be_immutable
class AnimatedAlertDialog extends StatefulWidget {
  Widget? child;
   AnimatedAlertDialog({super.key,this.child});

  @override
  _AnimatedAlertDialogState createState() => _AnimatedAlertDialogState();
}

class _AnimatedAlertDialogState extends State<AnimatedAlertDialog> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Dialog(
          backgroundColor:AppColors.whiteColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
            insetPadding: EdgeInsets.symmetric(
              horizontal: AppSizes.screenWidth * 0.04,
            ),
          child:widget.child
        ),
      ),
    );
  }
}
