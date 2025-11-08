import 'package:flutter/material.dart';
import 'splash_screen_3.dart';

class SplashScreen2 extends StatelessWidget {
  const SplashScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.cyan.shade50,
                    image: const DecorationImage(
                      image: AssetImage("assets/images/welcome.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // Title
                const Text(
                  "Welcome",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 10),

                // Subtext / deskripsi
                const Text(
                  "Don't worry! we get your cover.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.cyan,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 2),
                const Text(
                  "Use Wallie instead of cash or cards!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.cyan,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 30),

                // Bullet Indicator (2nd bullet aktif)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _bulletIndicator(isActive: false),
                    const SizedBox(width: 10),
                    _bulletIndicator(isActive: true),
                    const SizedBox(width: 10),
                    _bulletIndicator(isActive: false),
                  ],
                ),

                const SizedBox(height: 60),

                // Tombol Continue
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SplashScreen3(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.cyan,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Continue",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Widget bullet indikator reusable
  Widget _bulletIndicator({required bool isActive}) {
    return Container(
      width: isActive ? 14 : 12,
      height: isActive ? 14 : 12,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? Colors.cyan : const Color(0xFFedede9),
      ),
    );
  }
}
