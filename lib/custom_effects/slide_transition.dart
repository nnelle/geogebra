import 'package:flutter/material.dart';
import 'package:geogebra/menu/menu.dart';

class SlideUpPageRoute extends PageRouteBuilder {
  final Widget child;

  SlideUpPageRoute(
      {required this.child,
      required MenuPage Function(dynamic context) builder})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => child,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            var curvedAnimation =
                CurvedAnimation(parent: animation, curve: Curves.easeInOut);

            return Stack(
              children: [
                // Old page fading out
                Opacity(
                  opacity: 1.0 - curvedAnimation.value,
                  child: child,
                ),
                // New page sliding up
                SlideTransition(
                  position:
                      Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
                          .animate(curvedAnimation),
                  child: child,
                ),
              ],
            );
          },
        );
}
