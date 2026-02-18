import 'package:flutter/material.dart';
import 'loading_widget.dart';

showLoader(BuildContext context) {
  showDialog(
    useSafeArea: false,
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return const LoadingWidget();
    },
  );
}