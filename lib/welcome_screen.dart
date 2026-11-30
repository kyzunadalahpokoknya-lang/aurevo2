import 'package:flutter/material.dart';
import '../widgets/dynamic_island.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Padding(
      padding: const EdgeInsets.all(26),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 12),
        Row(children: [
          Container(width: 38, height: 38, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)), child: const Center(child: Text('A', style: TextStyle(color: Colors.black, fontWeight: FontWeight.w900, fontSize: 25)))),
          const SizedBox(width: 12),
          const Text('AUREVO', style: TextStyle(letterSpacing: 5, fontSize: 17, fontWeight: FontWeight.w700)),
        ]),
        const Spacer(),
        const AurevoDynamicIsland(),
        const SizedBox(height: 54),
        const Text('YOUR SOUND.\nYOUR SPACE.', style: TextStyle(fontSize: 38, height: 1.08, fontWeight: FontWeight.w800, letterSpacing: -1.5)),
        const SizedBox(height: 14),
        const Text('Discover music, build your library, and make every moment yours.', style: TextStyle(color: Colors.white60, height: 1.5, fontSize: 14)),
        const SizedBox(height: 34),
        SizedBox(width: double.infinity, child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black, padding: const EdgeInsets.symmetric(vertical: 17), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
          onPressed: () => Navigator.pushNamed(context, '/login'),
          child: const Text('GET STARTED', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.5)),
        )),
        const SizedBox(height: 12),
        SizedBox(width: double.infinity, child: OutlinedButton(
          style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white24), padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
          onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
          child: const Text('CONTINUE AS GUEST'),
        )),
        const SizedBox(height: 20),
      ]),
    )),
  );
}
