// lib/screens/stopwatch_screen.dart
import 'package:flutter/material.dart';
import '../utils/stopwatch_logic.dart';
import '../widgets/time_display.dart';
import '../widgets/stopwatch_button.dart';

class StopwatchScreen extends StatefulWidget {
  const StopwatchScreen({super.key});

  @override
  State<StopwatchScreen> createState() => _StopwatchScreenState();
}

class _StopwatchScreenState extends State<StopwatchScreen> {
  late StopwatchLogic stopwatch;

  @override
  void initState() {
    super.initState();
    stopwatch = StopwatchLogic(onTick: () {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF004e92), Color(0xFF000428)], // teal-blue
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "ChronoSpark",
                style: TextStyle(
                  fontSize: 28,
                  color: Colors.white70,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 40),
              TimeDisplay(time: stopwatch.formattedTime),
              const SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  StopwatchButton(
                    label: stopwatch.isRunning ? "Pause" : "Start",
                    color: stopwatch.isRunning
                        ? Colors.orangeAccent
                        : Colors.tealAccent.shade700,
                    onTap: () {
                      setState(() {
                        stopwatch.isRunning
                            ? stopwatch.pause()
                            : stopwatch.start();
                      });
                    },
                  ),
                  const SizedBox(width: 30),
                  StopwatchButton(
                    label: "Reset",
                    color: Colors.redAccent.shade200,
                    onTap: () {
                      setState(() {
                        stopwatch.reset();
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// // lib/screens/stopwatch_screen.dart
// import 'package:flutter/material.dart';
// import '../utils/stopwatch_logic.dart';
// import '../widgets/time_display.dart';
// import '../widgets/stopwatch_button.dart';
//
// class StopwatchScreen extends StatefulWidget {
//   const StopwatchScreen({super.key});
//
//   @override
//   State<StopwatchScreen> createState() => _StopwatchScreenState();
// }
//
// class _StopwatchScreenState extends State<StopwatchScreen>
//     with SingleTickerProviderStateMixin {
//   late StopwatchLogic stopwatch;
//
//   @override
//   void initState() {
//     super.initState();
//     stopwatch = StopwatchLogic(onTick: () {
//       setState(() {});
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFF004e92), Color(0xFF000428)], // teal-blue gradient
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: SafeArea(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Text(
//                 "ChronoSpark",
//                 style: TextStyle(
//                   fontSize: 28,
//                   color: Colors.white70,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               const SizedBox(height: 40),
//               TimeDisplay(time: stopwatch.formattedTime),
//               const SizedBox(height: 50),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   _buildButton(
//                     label: stopwatch.isRunning ? "Pause" : "Start",
//                     color: stopwatch.isRunning
//                         ? Colors.orangeAccent
//                         : Colors.tealAccent.shade700,
//                     onTap: () {
//                       setState(() {
//                         stopwatch.isRunning ? stopwatch.pause() : stopwatch.start();
//                       });
//                     },
//                   ),
//                   const SizedBox(width: 30),
//                   _buildButton(
//                     label: "Reset",
//                     color: Colors.redAccent.shade200,
//                     onTap: () {
//                       setState(() {
//                         stopwatch.reset();
//                       });
//                     },
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildButton({required String label, required Color color, required Function() onTap}) {
//     return ElevatedButton(
//       onPressed: onTap,
//       style: ElevatedButton.styleFrom(
//         backgroundColor: color,
//         foregroundColor: Colors.white,
//         padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//         elevation: 5,
//       ),
//       child: Text(
//         label,
//         style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
//       ),
//     );
//   }
// }
