import 'package:flutter/material.dart';

class AppHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  const AppHeader({super.key, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(22, 14, 22, 18),
    child: Row(children: [
      Container(
        width: 38, height: 38,
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
        alignment: Alignment.center,
        child: const Text('A', style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.w900)),
      ),
      const SizedBox(width: 11),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title.toUpperCase(), style: const TextStyle(letterSpacing: 4, fontSize: 16, fontWeight: FontWeight.w700)),
        if (subtitle != null) Text(subtitle!, style: const TextStyle(color: Colors.white54, fontSize: 11)),
      ])),
      IconButton(onPressed: () => Navigator.pushNamed(context, '/search'), icon: const Icon(Icons.search_rounded)),
      IconButton(onPressed: () => Navigator.pushNamed(context, '/profile'), icon: const Icon(Icons.person_outline_rounded)),
    ]),
  );
}
