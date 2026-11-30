import 'dart:ui';
import 'package:flutter/material.dart';

class AurevoDynamicIsland extends StatefulWidget {
  const AurevoDynamicIsland({super.key});
  @override
  State<AurevoDynamicIsland> createState() => _AurevoDynamicIslandState();
}

class _AurevoDynamicIslandState extends State<AurevoDynamicIsland> {
  bool expanded = false;
  bool playing = true;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () => setState(() => expanded = !expanded),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutCubic,
          width: expanded ? 310 : 174,
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF050505),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: Colors.white.withOpacity(.16)),
            boxShadow: [BoxShadow(color: Colors.white.withOpacity(.07), blurRadius: 18)],
          ),
          child: expanded
              ? Row(children: [
                  const CircleAvatar(radius: 17, backgroundColor: Color(0xFF292929), child: Icon(Icons.music_note, size: 18)),
                  const SizedBox(width: 10),
                  const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                    Text('AUREVO PLAYER', style: TextStyle(fontSize: 10, color: Colors.white54, letterSpacing: 1)),
                    Text('Ready to play', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                  ])),
                  IconButton(onPressed: () => setState(() => playing = !playing), icon: Icon(playing ? Icons.pause_rounded : Icons.play_arrow_rounded), color: Colors.white),
                  IconButton(onPressed: () => setState(() => expanded = false), icon: const Icon(Icons.keyboard_arrow_up_rounded), color: Colors.white70),
                ])
              : Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const CircleAvatar(radius: 12, backgroundColor: Color(0xFF292929), child: Icon(Icons.music_note, size: 13)),
                  Row(children: List.generate(7, (i) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 1.5),
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 180 + i * 35),
                      width: 3, height: [8.0, 14.0, 19.0, 11.0, 16.0, 9.0, 13.0][i],
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5)),
                    ),
                  ))),
                ]),
        ),
      ),
    );
  }
}
