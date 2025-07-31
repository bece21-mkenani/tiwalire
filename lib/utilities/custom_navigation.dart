import 'package:flutter/material.dart';

class SlideRoute extends PageRouteBuilder {
  final Widget page;
  final bool isEntering;

  SlideRoute({required this.page, this.isEntering = true})
      : super(
          pageBuilder: (
            BuildContext context,
            Animation<double> animation,
            Animation<double> secondaryAnimation,
          ) => page,
          transitionsBuilder: (
            BuildContext context,
            Animation<double> animation,
            Animation<double> secondaryAnimation,
            Widget child,
          ) {
            final curve = Curves.easeOutQuint;
            final curvedAnimation = CurvedAnimation(
              parent: animation,
              curve: curve,
            );

            return Stack(
              children: [
                // Current page sliding
                SlideTransition(
                  position: Tween<Offset>(
                    begin: Offset.zero,
                    end: isEntering 
                        ? const Offset(-0.3, 0) 
                        : const Offset(1.0, 0),
                  ).animate(curvedAnimation),
                  child: Container(color: Theme.of(context).scaffoldBackgroundColor),
                ),
                // New page sliding in
                SlideTransition(
                  position: Tween<Offset>(
                    begin: isEntering 
                        ? const Offset(1.0, 0) 
                        : const Offset(-0.3, 0),
                    end: Offset.zero,
                  ).animate(curvedAnimation),
                  child: child,
                )
              ],
            );
          },
          transitionDuration: const Duration(milliseconds: 400),
          reverseTransitionDuration: const Duration(milliseconds: 400),
        );
}