// lib/widgets/time_display.dart
import 'package:flutter/material.dart';

class TimeDisplay extends StatelessWidget {
  final String time;
  const TimeDisplay({super.key, required this.time});

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.9, end: 1.0).animate(animation),
            child: child,
          ),
        );
      },
      child: Text(
        time,
        key: ValueKey<String>(time), // this ensures animation triggers on change
        style: const TextStyle(
          fontSize: 64,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          letterSpacing: 1.5,
        ),
      ),
    );
  }
}

// // lib/widgets/time_display.dart
// import 'package:flutter/material.dart';
//
// class TimeDisplay extends StatelessWidget {
//   final String time;
//   const TimeDisplay({super.key, required this.time});
//
//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       time,
//       style: const TextStyle(
//         fontSize: 64,
//         fontWeight: FontWeight.bold,
//         color: Colors.white,
//         letterSpacing: 1.5,
//       ),
//     );
//   }
// }
