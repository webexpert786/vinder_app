import 'package:flutter/material.dart';

abstract class OverlaySupportState<T extends StatefulWidget> extends State<T> {
  OverlayState? get overlayState;
}