import 'package:flutter/material.dart';

class CustomPageRoute extends PageRouteBuilder {
  final Widget child;

  CustomPageRoute({required this.child})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => child,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            // const begin = 0.0;
            // const end = 1.0;
            const curve = Curves.easeInOut;
            var curvedAnimation =
                CurvedAnimation(parent: animation, curve: curve);

            return AnimatedBuilder(
              animation: curvedAnimation,
              builder: (context, child) {
                double progress = curvedAnimation.value;
                return Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.001) // perspective effect
                    ..rotateY((1 - progress) * 3.14 / 2), // leaf rotation
                  child: child,
                );
              },
              child: child,
            );
          },
        );
}
