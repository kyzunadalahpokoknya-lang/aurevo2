import 'dart:ui';
import 'package:flutter/material.dart';

class LiquidGlassNavbar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const LiquidGlassNavbar({super.key, required this.currentIndex, required this.onTap});

  static const _items = [
    (Icons.home_rounded, 'Home'),
    (Icons.search_rounded, 'Search'),
    (Icons.library_music_outlined, 'Library'),
    (Icons.person_outline_rounded, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.10),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white.withOpacity(.22)),
              boxShadow: [BoxShadow(color: Colors.white.withOpacity(.06), blurRadius: 24, spreadRadius: 1)],
            ),
            child: Row(
              children: List.generate(_items.length, (index) {
                final selected = currentIndex == index;
                final item = _items[index];
                return Expanded(child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onTap(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    padding: const EdgeInsets.symmetric(vertical: 9),
                    decoration: BoxDecoration(
                      color: selected ? Colors.white.withOpacity(.16) : Colors.transparent,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Icon(item.$1, color: selected ? Colors.white : Colors.white54, size: 22),
                      const SizedBox(height: 4),
                      Text(item.$2, style: TextStyle(fontSize: 10, color: selected ? Colors.white : Colors.white54, fontWeight: selected ? FontWeight.w700 : FontWeight.w400)),
                    ]),
                  ),
                ));
              }),
            ),
          ),
        ),
      ),
    );
  }
}
