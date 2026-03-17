import 'package:flutter/material.dart';

class CustomLogoLoader extends StatefulWidget {
  const CustomLogoLoader({super.key});

  @override
  State<CustomLogoLoader> createState() => _CustomLogoLoaderState();
}

class _CustomLogoLoaderState extends State<CustomLogoLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          //  Rotating circle
          RotationTransition(
            turns: _controller,
            child: Container(
              width: 90,
              height: 90,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.blue.withOpacity(0.5),
                  width: 3,
                ),
              ),
              child: ClipOval(
                child: Image.asset('assets/nmmartlogo.jpeg', fit: BoxFit.cover),
              ),
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            "Loading...",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
