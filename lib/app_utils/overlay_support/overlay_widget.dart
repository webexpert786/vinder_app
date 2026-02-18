import 'package:flutter/material.dart';
import 'overlay_support_state.dart';

final GlobalKey<OverlaySupportState> keyFinder = GlobalKey(debugLabel: 'overlay_support');

class OverlayWidget extends StatefulWidget{
  final Widget child;
  OverlayWidget(this.child):super(key: keyFinder);

  @override
  OverlaySupportState<OverlayWidget> createState() => _OverlayWidgetState();
}

class _OverlayWidgetState extends OverlaySupportState<OverlayWidget> {
  @override
  Widget build(BuildContext context) {
    assert(() {
      if (context.findAncestorWidgetOfExactType<OverlayWidget>() != null) {
        throw FlutterError('There is already an GlobalOverlaySupport in the Widget tree.');
      }
      return true;
    }());
    return widget.child;
  }

  @override
  OverlayState? get overlayState {
    NavigatorState? navigator;
    void visitor(Element element) {
      if (navigator != null) return;

      if (element.widget is Navigator) {
        navigator = (element as StatefulElement).state as NavigatorState?;
      } else {
        element.visitChildElements(visitor);
      }
    }

    context.visitChildElements(visitor);

    assert(navigator != null, '''It looks like you are not using Navigator in your app.

         do you wrapped you app widget like this?

           OverlaySupport(
           child: MaterialApp(
             title: 'Overlay Support Example',
             home: HomePage(),
           ),
         )

      ''');
    return navigator?.overlay;
  }

}