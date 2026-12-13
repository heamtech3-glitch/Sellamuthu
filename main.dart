import 'package:flutter/material.dart';

void main() => runApp(const TalkSmartApp());

const navy = Color(0xFF153B79);
const blue = Color(0xFF2463B9);
const orange = Color(0xFFF28C28);

class TalkSmartApp extends StatefulWidget {
  const TalkSmartApp({super.key});
  @override
  State<TalkSmartApp> createState() => _TalkSmartAppState();
}

class _TalkSmartAppState extends State<TalkSmartApp> {
  ThemeMode mode = ThemeMode.light;
  void toggleTheme(bool dark) => setState(() => mode = dark ? ThemeMode.dark : ThemeMode.light);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TALK SMART',
      themeMode: mode,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      home: MainShell(isDark: mode == ThemeMode.dark, onThemeChanged: toggleTheme),
    );
  }

  ThemeData _theme(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final scheme = ColorScheme.fromSeed(
      seedColor: navy,
      brightness: brightness,
      primary: dark ? const Color(0xFF8DB8FF) : navy,
      secondary: orange,
      surface: dark ? const Color(0xFF142238) : Colors.white,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: dark ? const Color(0xFF0C1728) : const Color(0xFFF5F7FC),
      appBarTheme: AppBarTheme(
        backgroundColor: dark ? const Color(0xFF0C1728) : const Color(0xFFF5F7FC),
        foregroundColor: dark ? Colors.white : navy,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: dark ? const Color(0xFF142238) : Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        margin: EdgeInsets.zero,
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;
  const MainShell({super.key, required this.isDark, required this.onThemeChanged});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomePage(),
      const SpeakingPage(),
      const LessonsPage(),
      const ProgressPage(),
      ProfilePage(isDark: widget.isDark, onThemeChanged: widget.onThemeChanged),
    ];
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: index, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (v) => setState(() => index = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.mic_none), selectedIcon: Icon(Icons.mic), label: 'Speak'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Lessons'),
          NavigationDestination(icon: Icon(Icons.insights_outlined), selectedIcon: Icon(Icons.insights), label: 'Progress'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class PageFrame extends StatelessWidget {
  final String title;
  final Widget child;
  const PageFrame({super.key, required this.title, required this.child});
  @override
  Widget build(BuildContext context) => CustomScrollView(
    slivers: [
      SliverAppBar(pinned: true, title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800))),
      SliverPadding(padding: const EdgeInsets.fromLTRB(20, 8, 20, 28), sliver: SliverToBoxAdapter(child: child)),
    ],
  );
}

class BrandMark extends StatelessWidget {
  const BrandMark({super.key});
  @override
  Widget build(BuildContext context) => Row(children: [
    ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.asset('assets/talk_smart_logo.jpg', width: 54, height: 54, fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => const CircleAvatar(backgroundColor: navy, child: Icon(Icons.school, color: Colors.white))),
    ),
    const SizedBox(width: 12),
    const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('TALK SMART', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: 1, color: blue)),
      Text('INSPIRE TO SPEAK FLUENT', style: TextStyle(fontSize: 9, letterSpacing: 1.2, color: orange, fontWeight: FontWeight.w800)),
    ]),
  ]);
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(title: 'Home', child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const BrandMark(),
    const SizedBox(height: 26),
    Text('Good evening 👋', style: Theme.of(context).textTheme.titleMedium),
    const SizedBox(height: 4),
    Text('Ready to improve your English?', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
    const SizedBox(height: 20),
    Card(child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text('Your daily goal', style: TextStyle(fontWeight: FontWeight.w800)),
        Text('15 / 30 min', style: TextStyle(color: orange, fontWeight: FontWeight.w800)),
      ]),
      const SizedBox(height: 12),
      const LinearProgressIndicator(value: .5, minHeight: 9, borderRadius: BorderRadius.all(Radius.circular(8)), color: orange),
      const SizedBox(height: 8),
      Text('You are halfway there. Keep going!', style: Theme.of(context).textTheme.bodySmall),
    ]))),
    const SizedBox(height: 18),
    FilledButton.icon(
      style: FilledButton.styleFrom(backgroundColor: orange, minimumSize: const Size.fromHeight(56), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Open Speak from the bottom navigation.'))),
      icon: const Icon(Icons.mic), label: const Text('Start Speaking', style: TextStyle(fontWeight: FontWeight.w800)),
    ),
    const SizedBox(height: 22),
    const SectionTitle('Continue learning'),
    const SizedBox(height: 10),
    const LessonTile(icon: Icons.chat_bubble_outline, title: 'Daily conversation', subtitle: 'Practice useful everyday sentences', progress: .35),
    const SizedBox(height: 12),
    const SectionTitle('Today’s focus'),
    const SizedBox(height: 10),
    const TipCard(),
  ]));
}

class SpeakingPage extends StatefulWidget {
  const SpeakingPage({super.key});
  @override
  State<SpeakingPage> createState() => _SpeakingPageState();
}
class _SpeakingPageState extends State<SpeakingPage> {
  bool listening = false;
  @override
  Widget build(BuildContext context) => PageFrame(title: 'Speaking Coach', child: Column(children: [
    const SizedBox(height: 10),
    CircleAvatar(radius: 44, backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: Icon(Icons.school, size: 42, color: Theme.of(context).colorScheme.primary)),
    const SizedBox(height: 14),
    Text('Your AI English Coach', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
    const SizedBox(height: 6),
    Text('Practice naturally. Learn at your own pace.', style: Theme.of(context).textTheme.bodyMedium, textAlign: TextAlign.center),
    const SizedBox(height: 24),
    const CoachBubble(label: 'AI TEACHER', text: 'Hello! What did you do today?'),
    const SizedBox(height: 12),
    const CoachBubble(label: 'TRY SAYING', text: '“Today I went to the market.”', isUser: true),
    const SizedBox(height: 12),
    Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Tamil explanation', style: TextStyle(fontWeight: FontWeight.w800, color: orange)),
      const SizedBox(height: 6),
      const Text('“Went” என்பது “go” என்ற வினைச்சொல்லின் கடந்தகால வடிவம்.'),
      const SizedBox(height: 10),
      Text('Example: I went to work yesterday.', style: Theme.of(context).textTheme.bodySmall),
    ]))),
    const SizedBox(height: 26),
    GestureDetector(
      onTap: () => setState(() => listening = !listening),
      child: CircleAvatar(radius: 38, backgroundColor: listening ? Colors.redAccent : orange, child: Icon(listening ? Icons.stop : Icons.mic, color: Colors.white, size: 34)),
    ),
    const SizedBox(height: 12),
    Text(listening ? 'Listening demo… tap to stop' : 'Tap the microphone to practise', style: const TextStyle(fontWeight: FontWeight.w700)),
    const SizedBox(height: 8),
    Text('Voice recording and AI feedback require speech and AI service integration.', style: Theme.of(context).textTheme.bodySmall, textAlign: TextAlign.center),
  ]));
}

class LessonsPage extends StatelessWidget {
  const LessonsPage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(title: 'Lessons', child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text('Build your confidence, one lesson at a time.', style: Theme.of(context).textTheme.bodyLarge),
    const SizedBox(height: 18),
    const LessonTile(icon: Icons.waving_hand_outlined, title: 'Basic English', subtitle: 'Start with everyday words and sentences', progress: .2),
    const SizedBox(height: 12),
    const LessonTile(icon: Icons.forum_outlined, title: 'Daily Conversation', subtitle: 'Speak in common real-life situations', progress: .4),
    const SizedBox(height: 12),
    const LessonTile(icon: Icons.spellcheck, title: 'Grammar', subtitle: 'Tenses, sentence building and questions', progress: .1),
    const SizedBox(height: 12),
    const LessonTile(icon: Icons.record_voice_over_outlined, title: 'Pronunciation', subtitle: 'Improve clarity and confidence', progress: 0),
    const SizedBox(height: 12),
    const LessonTile(icon: Icons.work_outline, title: 'Interview English', subtitle: 'Prepare for professional conversations', progress: 0),
  ]));
}

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(title: 'Your Progress', child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text('Small steps make fluent speakers.', style: Theme.of(context).textTheme.bodyLarge),
    const SizedBox(height: 18),
    const Row(children: [
      Expanded(child: StatCard(value: '85%', label: 'Speaking score', icon: Icons.mic)),
      SizedBox(width: 12),
      Expanded(child: StatCard(value: '120', label: 'Words learned', icon: Icons.abc)),
    ]),
    const SizedBox(height: 12),
    const Row(children: [
      Expanded(child: StatCard(value: '25', label: 'Lessons done', icon: Icons.menu_book)),
      SizedBox(width: 12),
      Expanded(child: StatCard(value: '7 days', label: 'Learning streak', icon: Icons.local_fire_department)),
    ]),
    const SizedBox(height: 22),
    const SectionTitle('Weekly activity'),
    const SizedBox(height: 12),
    Card(child: Padding(padding: const EdgeInsets.all(18), child: SizedBox(height: 150, child: Row(
      crossAxisAlignment: CrossAxisAlignment.end, mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: const [
        ActivityBar(day: 'M', height: 48), ActivityBar(day: 'T', height: 78), ActivityBar(day: 'W', height: 58),
        ActivityBar(day: 'T', height: 110), ActivityBar(day: 'F', height: 88), ActivityBar(day: 'S', height: 125), ActivityBar(day: 'S', height: 35),
      ],
    )))),
    const SizedBox(height: 18),
    const SectionTitle('Keep improving'),
    const SizedBox(height: 8),
    const TipCard(),
    const SizedBox(height: 8),
    Text('Sample dashboard values – connect saved learning data for real statistics.', style: Theme.of(context).textTheme.bodySmall),
  ]));
}

class ProfilePage extends StatelessWidget {
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;
  const ProfilePage({super.key, required this.isDark, required this.onThemeChanged});
  @override
  Widget build(BuildContext context) => PageFrame(title: 'Profile', child: Column(children: [
    const CircleAvatar(radius: 42, backgroundColor: Color(0xFFE4EDFF), child: Icon(Icons.person, size: 44, color: navy)),
    const SizedBox(height: 10),
    Text('English Learner', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
    Text('Beginner level', style: Theme.of(context).textTheme.bodySmall),
    const SizedBox(height: 24),
    const ProfileRow(icon: Icons.translate, title: 'Explanation language', value: 'Tamil + English'),
    const ProfileRow(icon: Icons.flag_outlined, title: 'Learning goal', value: 'Speak confidently'),
    const ProfileRow(icon: Icons.notifications_none, title: 'Daily reminder', value: 'Manage reminders'),
    const ProfileRow(icon: Icons.record_voice_over, title: 'Voice settings', value: 'Coming soon'),
    SwitchListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      tileColor: Theme.of(context).cardColor,
      secondary: const Icon(Icons.dark_mode_outlined),
      title: const Text('Dark mode', style: TextStyle(fontWeight: FontWeight.w700)),
      value: isDark,
      onChanged: onThemeChanged,
    ),
    const SizedBox(height: 12),
    const ProfileRow(icon: Icons.help_outline, title: 'Help & support', value: 'Get assistance'),
    const ProfileRow(icon: Icons.privacy_tip_outlined, title: 'Privacy', value: 'Privacy information'),
  ]));
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Text(text, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900));
}
class LessonTile extends StatelessWidget {
  final IconData icon; final String title; final String subtitle; final double progress;
  const LessonTile({super.key, required this.icon, required this.title, required this.subtitle, required this.progress});
  @override
  Widget build(BuildContext context) => Card(child: Padding(padding: const EdgeInsets.all(15), child: Row(children: [
    CircleAvatar(backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: Icon(icon, color: Theme.of(context).colorScheme.primary)),
    const SizedBox(width: 12),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
      const SizedBox(height: 3),
      Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
      const SizedBox(height: 9),
      LinearProgressIndicator(value: progress, minHeight: 5, borderRadius: BorderRadius.circular(6), color: orange),
    ])),
    const SizedBox(width: 8), const Icon(Icons.chevron_right),
  ])));
}
class TipCard extends StatelessWidget {
  const TipCard({super.key});
  @override
  Widget build(BuildContext context) => Card(child: Padding(padding: const EdgeInsets.all(16), child: Row(children: [
    const Icon(Icons.lightbulb_outline, color: orange, size: 28), const SizedBox(width: 12),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Daily speaking tip', style: TextStyle(fontWeight: FontWeight.w800)),
      const SizedBox(height: 4),
      Text('Speak for five minutes every day. Consistency builds confidence.', style: Theme.of(context).textTheme.bodySmall),
    ])),
  ])));
}
class CoachBubble extends StatelessWidget {
  final String label; final String text; final bool isUser;
  const CoachBubble({super.key, required this.label, required this.text, this.isUser = false});
  @override
  Widget build(BuildContext context) => Align(alignment: isUser ? Alignment.centerRight : Alignment.centerLeft, child: Container(
    constraints: const BoxConstraints(maxWidth: 310), padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: isUser ? Theme.of(context).colorScheme.primaryContainer : Theme.of(context).cardColor, borderRadius: BorderRadius.circular(18)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(fontSize: 10, color: orange, fontWeight: FontWeight.w900, letterSpacing: 1)),
      const SizedBox(height: 6), Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
    ]),
  ));
}
class StatCard extends StatelessWidget {
  final String value; final String label; final IconData icon;
  const StatCard({super.key, required this.value, required this.label, required this.icon});
  @override
  Widget build(BuildContext context) => Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Icon(icon, color: orange), const SizedBox(height: 10),
    Text(value, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
    Text(label, style: Theme.of(context).textTheme.bodySmall),
  ])));
}
class ActivityBar extends StatelessWidget {
  final String day; final double height;
  const ActivityBar({super.key, required this.day, required this.height});
  @override
  Widget build(BuildContext context) => Column(mainAxisAlignment: MainAxisAlignment.end, children: [
    Container(width: 22, height: height, decoration: BoxDecoration(color: orange, borderRadius: BorderRadius.circular(8))),
    const SizedBox(height: 8), Text(day, style: Theme.of(context).textTheme.bodySmall),
  ]);
}
class ProfileRow extends StatelessWidget {
  final IconData icon; final String title; final String value;
  const ProfileRow({super.key, required this.icon, required this.title, required this.value});
  @override
  Widget build(BuildContext context) => Card(child: ListTile(
    leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
    subtitle: Text(value), trailing: const Icon(Icons.chevron_right),
  ));
}
