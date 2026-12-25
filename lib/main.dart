import 'package:flutter/material.dart';

void main() {
  runApp(const AyatiApp());
}

class AyatiApp extends StatelessWidget {
  const AyatiApp({super.key});

  @override
  Widget build(BuildContext context) {
    const deepGreen = Color(0xFF073B2A);
    const gold = Color(0xFFD8B56D);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'آياتي',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF071E18),
        colorScheme: ColorScheme.fromSeed(
          seedColor: deepGreen,
          brightness: Brightness.dark,
          primary: gold,
          surface: const Color(0xFF0D2B21),
        ),
        fontFamily: 'sans-serif',
      ),
      home: const AyatiHomePage(),
    );
  }
}

class AyatiHomePage extends StatelessWidget {
  const AyatiHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('آياتي'),
          centerTitle: true,
          backgroundColor: const Color(0xFF073B2A),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 28),
              const Icon(Icons.mosque_rounded, size: 76, color: Color(0xFFD8B56D)),
              const SizedBox(height: 18),
              const Text(
                'صمّم فيديوهات القرآن الكريم',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'اختر السورة والقارئ والخلفية، ثم جهّز تصميمك.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, height: 1.7),
              ),
              const SizedBox(height: 32),
              _ActionTile(
                icon: Icons.video_settings_rounded,
                title: 'إنشاء فيديو جديد',
                subtitle: 'إعداد مشروع فيديو قرآن',
                onTap: () => _showNotice(context),
              ),
              const SizedBox(height: 12),
              _ActionTile(
                icon: Icons.video_library_rounded,
                title: 'مشاريعي',
                subtitle: 'عرض المشاريع المحفوظة',
                onTap: () => _showNotice(context),
              ),
              const Spacer(),
              const Text(
                'صدقة جارية على روح منه وإسراء',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFFD8B56D), fontSize: 13),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  static void _showNotice(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('سيتم إضافة هذه الميزة في المرحلة التالية.')),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF0D2B21),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        leading: Icon(icon, color: const Color(0xFFD8B56D), size: 30),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_left_rounded),
        onTap: onTap,
      ),
    );
  }
}