import 'package:flutter/material.dart';
import 'dart:async';
import 'package:audioplayers/audioplayers.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: SpookyScaryApp());
  }
}

class SpookyScaryApp extends StatelessWidget {
  const SpookyScaryApp({super.key});

  // --- Custom Jumpscare Function ---
  void _showJumpScare(BuildContext context) async {
    final player = AudioPlayer();
    player.play(AssetSource('images/jumpscaresound.mp3'));

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        // Close after 2 seconds automatically
        Timer(const Duration(seconds: 2), () {
          Navigator.of(context).pop();
          player.stop();
        });

        return Stack(
          children: [
            // Fullscreen scary image
            Positioned.fill(
              child: Image.asset('images/jumpscare.png', fit: BoxFit.cover),
            ),
          ],
        );
      },
    );
  }

  // --- Main App UI ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Spooky Scary App")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Positioned.fill(
              child: Image.network(
                "https://media3.giphy.com/media/v1.Y2lkPTc5MGI3NjExeDAyaWtnYWx3YXB4NmtrZ2QwbGVtZDlpdnA5cmpncWk1aXVhMzF3ZiZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/3ohhwfAa9rbXaZe86c/giphy.gif", // 👈 your GIF link here
                fit: BoxFit.cover,
              ),
            ),

            const Text(
              "What day is Halloween?",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => _showJumpScare(context),
                  child: const Text("Oct 30"),
                ),
                const SizedBox(width: 15),
                ElevatedButton(
                  onPressed: () {
                    // Correct answer
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Correct! 🎃 Halloween is Oct 31!"),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  child: const Text("Oct 31"),
                ),
                const SizedBox(width: 15),
                ElevatedButton(
                  onPressed: () => _showJumpScare(context),
                  child: const Text("Oct 32"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
