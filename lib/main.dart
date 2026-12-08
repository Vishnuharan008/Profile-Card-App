import 'package:flutter/material.dart';

void main() => runApp(const ProfileCardApp());

class ProfileCardApp extends StatelessWidget {
  const ProfileCardApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Profile Card App',
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6558D3))),
    home: const ProfilePage(),
  );
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF3F1FA),
    appBar: AppBar(title: const Text('My Profile'), centerTitle: true),
    body: Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 420),
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(26),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(.08), blurRadius: 24, offset: const Offset(0, 10))],
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const CircleAvatar(radius: 58, backgroundColor: Color(0xFF6558D3),
              child: Text('VS', style: TextStyle(color: Colors.white, fontSize: 38, fontWeight: FontWeight.bold))),
            const SizedBox(height: 20),
            const Text('Vishnuharan V S', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Aspiring Software Developer', style: TextStyle(color: Colors.grey, fontSize: 15)),
            const SizedBox(height: 24),
            const Divider(),
            const Detail(icon: Icons.email_outlined, label: 'EMAIL', value: 'your.email@example.com'),
            const Detail(icon: Icons.phone_outlined, label: 'PHONE', value: '+91 98765 43210'),
            const Detail(icon: Icons.location_on_outlined, label: 'LOCATION', value: 'Tamil Nadu, India'),
            const Detail(icon: Icons.code, label: 'GITHUB', value: 'github.com/Vishnuharan008'),
          ]),
        ),
      ),
    ),
  );
}

class Detail extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const Detail({super.key, required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 11),
    child: Row(children: [
      Container(width: 44, height: 44,
        decoration: BoxDecoration(color: const Color(0xFFF0EEFF), borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, color: const Color(0xFF6558D3))),
      const SizedBox(width: 14),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold, letterSpacing: 1.1)),
        const SizedBox(height: 4),
        SelectableText(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      ])),
    ]),
  );
}
