
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PatenteBanglaApp());
}

class PatenteBanglaApp extends StatefulWidget {
  const PatenteBanglaApp({super.key});

  @override
  State<PatenteBanglaApp> createState() => _PatenteBanglaAppState();
}

class _PatenteBanglaAppState extends State<PatenteBanglaApp> {
  bool _darkMode = false;

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _darkMode = prefs.getBool('darkMode') ?? false);
  }

  Future<void> _toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _darkMode = !_darkMode);
    await prefs.setBool('darkMode', _darkMode);
  }

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF2F73E8);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Patente Bangla',
      themeMode: _darkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: blue),
        scaffoldBackgroundColor: const Color(0xFFF3F6FA),
        fontFamily: 'Roboto',
        cardTheme: const CardThemeData(
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(24)),
          ),
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: blue,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0D1728),
        cardTheme: const CardThemeData(
          elevation: 0,
          margin: EdgeInsets.zero,
          color: Color(0xFF16233A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(24)),
          ),
        ),
      ),
      home: SplashScreen(
        darkMode: _darkMode,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({
    super.key,
    required this.darkMode,
    required this.onToggleTheme,
  });

  final bool darkMode;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1F3C),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 112,
                  height: 112,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFF2BD49), Color(0xFFFFE69A)],
                    ),
                    borderRadius: BorderRadius.circular(34),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'PB',
                    style: TextStyle(
                      color: Color(0xFF0D1F3C),
                      fontSize: 38,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Patente Bangla',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Domande italiane. Aiuto semplice in বাংলা.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFFDCE7F6), fontSize: 16),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: 280,
                  child: FilledButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (_) => AppShell(
                            darkMode: darkMode,
                            onToggleTheme: onToggleTheme,
                          ),
                        ),
                      );
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF2F73E8),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text(
                      'Inizia',
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.darkMode,
    required this.onToggleTheme,
  });

  final bool darkMode;
  final VoidCallback onToggleTheme;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  late final List<Widget> _pages = [
    HomeScreen(
      darkMode: widget.darkMode,
      onToggleTheme: widget.onToggleTheme,
      onStartQuiz: _openQuiz,
      onOpenJourney: () => setState(() => _index = 1),
      onOpenTopics: _openTopics,
      onOpenProfile: () => setState(() => _index = 3),
    ),
    JourneyScreen(onStartQuiz: _openQuiz),
    QuizLandingScreen(onStartQuiz: _openQuiz, onOpenTopics: _openTopics),
    ProfileScreen(
      darkMode: widget.darkMode,
      onToggleTheme: widget.onToggleTheme,
      onOpenJourney: () => setState(() => _index = 1),
    ),
  ];

  void _openQuiz() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const QuizScreen()),
    );
  }

  void _openTopics() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TopicsScreen(onStartQuiz: _openQuiz),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.route_outlined), label: 'Studio'),
          NavigationDestination(icon: Icon(Icons.quiz_outlined), label: 'Quiz'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profilo'),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.darkMode,
    required this.onToggleTheme,
    required this.onStartQuiz,
    required this.onOpenJourney,
    required this.onOpenTopics,
    required this.onOpenProfile,
  });

  final bool darkMode;
  final VoidCallback onToggleTheme;
  final VoidCallback onStartQuiz;
  final VoidCallback onOpenJourney;
  final VoidCallback onOpenTopics;
  final VoidCallback onOpenProfile;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0D1F3C), Color(0xFF17345F)],
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(34)),
            ),
            padding: const EdgeInsets.fromLTRB(18, 24, 18, 52),
            child: SafeArea(
              bottom: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _BrandMark(),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Patente Bangla',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 18,
                              ),
                            ),
                            Text(
                              'Italian theory with Bengali help',
                              style: TextStyle(color: Color(0xFFD5E0F1)),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: onToggleTheme,
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white12,
                          foregroundColor: Colors.white,
                        ),
                        icon: Icon(darkMode ? Icons.light_mode : Icons.dark_mode),
                      ),
                    ],
                  ),
                  const SizedBox(height: 26),
                  const Text(
                    'Continua il tuo percorso',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 29,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Leggi prima in italiano. Usa l’aiuto Bengali solo quando serve.',
                    style: TextStyle(color: Color(0xFFD6E1F2), height: 1.45),
                  ),
                ],
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 28),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              Transform.translate(
                offset: const Offset(0, -30),
                child: _DailyGoalCard(onStartQuiz: onStartQuiz),
              ),
              Transform.translate(
                offset: const Offset(0, -12),
                child: Column(
                  children: [
                    _SectionTitle(title: 'Scelta rapida'),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          flex: 6,
                          child: _FeatureCard(
                            title: 'Mock Test',
                            subtitle: '30 domande • 20 minuti',
                            icon: Icons.flag,
                            gradient: const [Color(0xFF6F58D5), Color(0xFF4E37AF)],
                            onTap: onStartQuiz,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 4,
                          child: Column(
                            children: [
                              _SmallActionCard(
                                icon: Icons.menu_book_outlined,
                                title: 'Per argomento',
                                subtitle: 'Scegli il capitolo',
                                onTap: onOpenTopics,
                              ),
                              const SizedBox(height: 12),
                              _SmallActionCard(
                                icon: Icons.route_outlined,
                                title: 'Percorso',
                                subtitle: 'Vedi i progressi',
                                onTap: onOpenJourney,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _SectionTitle(title: 'I tuoi progressi', action: 'Dettagli', onTap: onOpenProfile),
                    const SizedBox(height: 12),
                    const Row(
                      children: [
                        Expanded(child: _StatCard(value: '68%', label: 'Precisione')),
                        SizedBox(width: 10),
                        Expanded(child: _StatCard(value: '142', label: 'Domande')),
                        SizedBox(width: 10),
                        Expanded(child: _StatCard(value: '7', label: 'Badge')),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _SectionTitle(title: 'Prossimo argomento', action: 'Tutti', onTap: onOpenTopics),
                    const SizedBox(height: 12),
                    TopicTile(
                      topic: topics[2],
                      onTap: onOpenJourney,
                    ),
                  ],
                ),
              ),
            ]),
          ),
        ),
      ],
    );
  }
}

class _BrandMark extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFF2BD49), Color(0xFFFFE69A)],
        ),
        borderRadius: BorderRadius.circular(17),
      ),
      alignment: Alignment.center,
      child: const Text(
        'PB',
        style: TextStyle(
          color: Color(0xFF0D1F3C),
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _DailyGoalCard extends StatelessWidget {
  const _DailyGoalCard({required this.onStartQuiz});
  final VoidCallback onStartQuiz;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            const Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Obiettivo di oggi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                      SizedBox(height: 4),
                      Text('10 domande • 4 completate'),
                    ],
                  ),
                ),
                Chip(label: Text('🔥 3 giorni')),
              ],
            ),
            const SizedBox(height: 16),
            const LinearProgressIndicator(value: 0.4, minHeight: 10, borderRadius: BorderRadius.all(Radius.circular(99))),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: onStartQuiz,
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Text('Continua pratica', style: TextStyle(fontWeight: FontWeight.w900)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradient,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final List<Color> gradient;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(23),
      child: Ink(
        height: 166,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: gradient),
          borderRadius: BorderRadius.circular(23),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.white, size: 38),
            const Spacer(),
            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18)),
            const SizedBox(height: 5),
            Text(subtitle, style: const TextStyle(color: Color(0xFFE8E2FF))),
          ],
        ),
      ),
    );
  }
}

class _SmallActionCard extends StatelessWidget {
  const _SmallActionCard({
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
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 26),
              const SizedBox(height: 8),
              Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
              const SizedBox(height: 3),
              Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, this.action, this.onTap});
  final String title;
  final String? action;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900))),
        if (action != null) TextButton(onPressed: onTap, child: Text(action!)),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
            const SizedBox(height: 4),
            Text(label, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class JourneyScreen extends StatelessWidget {
  const JourneyScreen({super.key, required this.onStartQuiz});
  final VoidCallback onStartQuiz;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Percorso di apprendimento')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  const Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Preparazione esame', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                            SizedBox(height: 4),
                            Text('3 di 8 capitoli sbloccati'),
                          ],
                        ),
                      ),
                      Chip(label: Text('42%')),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const LinearProgressIndicator(value: 0.42, minHeight: 10, borderRadius: BorderRadius.all(Radius.circular(99))),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ...topics.map(
            (topic) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TopicTile(
                topic: topic,
                onTap: topic.status == TopicStatus.active ? onStartQuiz : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TopicsScreen extends StatelessWidget {
  const TopicsScreen({super.key, required this.onStartQuiz});
  final VoidCallback onStartQuiz;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Argomenti')),
      body: ListView.separated(
        padding: const EdgeInsets.all(18),
        itemCount: topics.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, index) => TopicTile(
          topic: topics[index],
          onTap: onStartQuiz,
        ),
      ),
    );
  }
}

class TopicTile extends StatelessWidget {
  const TopicTile({super.key, required this.topic, this.onTap});
  final Topic topic;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final statusText = switch (topic.status) {
      TopicStatus.done => 'Completato',
      TopicStatus.active => 'Continua',
      TopicStatus.locked => 'Bloccato',
    };

    return Card(
      child: ListTile(
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        leading: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: const Color(0xFFEDF4FF),
            borderRadius: BorderRadius.circular(17),
          ),
          alignment: Alignment.center,
          child: Text(topic.icon, style: const TextStyle(fontSize: 25)),
        ),
        title: Text(topic.italian, style: const TextStyle(fontWeight: FontWeight.w900)),
        subtitle: Text('${topic.bengali} • ${topic.count} domande\n$statusText'),
        isThreeLine: true,
        trailing: Icon(
          topic.status == TopicStatus.locked ? Icons.lock_outline : Icons.chevron_right,
        ),
      ),
    );
  }
}

class QuizLandingScreen extends StatelessWidget {
  const QuizLandingScreen({
    super.key,
    required this.onStartQuiz,
    required this.onOpenTopics,
  });

  final VoidCallback onStartQuiz;
  final VoidCallback onOpenTopics;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            _FeatureCard(
              title: 'Mock Test',
              subtitle: '30 domande • 20 minuti',
              icon: Icons.flag,
              gradient: const [Color(0xFF6F58D5), Color(0xFF4E37AF)],
              onTap: onStartQuiz,
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: onOpenTopics,
                icon: const Icon(Icons.menu_book_outlined),
                label: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Text('Scegli per argomento'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final FlutterTts _flutterTts = FlutterTts();
  bool _ttsReady = false;
  bool _ttsInitializing = false;
  bool _ttsSpeaking = false;
  int _index = 0;
  int _score = 0;
  bool _answered = false;
  bool? _selected;
  int _seconds = 20 * 60;
  Timer? _timer;

  Question get _question => questions[_index];

  @override
  void initState() {
    super.initState();
    unawaited(_initializeTts());
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_seconds <= 0) {
        _timer?.cancel();
        _showResult();
      } else {
        setState(() => _seconds--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    unawaited(_flutterTts.stop());
    super.dispose();
  }

  Future<bool> _initializeTts() async {
    if (_ttsReady) return true;
    if (_ttsInitializing) return false;

    _ttsInitializing = true;
    try {
      final available = await _flutterTts.isLanguageAvailable('it-IT');
      if (available != true) return false;

      await _flutterTts.setLanguage('it-IT');
      await _flutterTts.setSpeechRate(0.45);
      await _flutterTts.setPitch(1.0);
      await _flutterTts.setAwaitSpeakCompletion(true);
      _ttsReady = true;
      return true;
    } catch (_) {
      return false;
    } finally {
      _ttsInitializing = false;
      if (mounted) setState(() {});
    }
  }

  void _showTtsUnavailable() {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Voce italiana non disponibile. Installa o attiva una voce italiana nelle impostazioni del dispositivo.',
        ),
      ),
    );
  }

  String get _time {
    final minutes = (_seconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void _answer(bool value) {
    if (_answered) return;
    final correct = value == _question.answer;
    setState(() {
      _answered = true;
      _selected = value;
      if (correct) _score++;
    });
  }

  void _next() {
    if (_index == questions.length - 1) {
      _showResult();
      return;
    }
    setState(() {
      _index++;
      _answered = false;
      _selected = null;
    });
  }

  void _showResult() {
    _timer?.cancel();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => ResultScreen(score: _score, total: questions.length),
      ),
    );
  }

  void _openHelp() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => HelpSheet(question: _question),
    );
  }

  Future<void> _speakQuestion() async {
    if (_ttsSpeaking) return;
    if (!_ttsReady && !await _initializeTts()) {
      _showTtsUnavailable();
      return;
    }

    if (mounted) setState(() => _ttsSpeaking = true);
    try {
      await _flutterTts.stop();
      final result = await _flutterTts.speak(_question.italian);
      if (result != 1) _showTtsUnavailable();
    } catch (_) {
      _showTtsUnavailable();
    } finally {
      if (mounted) setState(() => _ttsSpeaking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = (_index + 1) / questions.length;
    final isCorrect = _selected == _question.answer;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Esame Patente B'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.star_border)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Row(
            children: [
              Expanded(child: Text('Domanda ${_index + 1}/${questions.length}')),
              Text('⏱ $_time', style: const TextStyle(fontWeight: FontWeight.w900)),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress,
            minHeight: 10,
            borderRadius: const BorderRadius.all(Radius.circular(99)),
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Chip(label: Text(_question.topic)),
                      const Spacer(),
                      IconButton(
                        onPressed: _openHelp,
                        icon: const Icon(Icons.info_outline),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _question.italian,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, height: 1.4),
                  ),
                  const SizedBox(height: 18),
                  TrafficSign(type: _question.sign),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        tooltip: _ttsSpeaking ? 'Riproduzione in corso' : 'Ascolta la domanda',
                        onPressed: _ttsSpeaking || _ttsInitializing ? null : _speakQuestion,
                        icon: _ttsSpeaking || _ttsInitializing
                            ? const SizedBox.square(
                                dimension: 20,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.volume_up_outlined),
                      ),
                      IconButton(onPressed: () {}, icon: const Icon(Icons.flag_outlined)),
                      TextButton(onPressed: _openHelp, child: const Text('বাংলা')),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton(
                          onPressed: () => _answer(true),
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF1F9A63),
                            padding: const EdgeInsets.symmetric(vertical: 18),
                          ),
                          child: const Text('VERO', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton(
                          onPressed: () => _answer(false),
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFFD94D4D),
                            padding: const EdgeInsets.symmetric(vertical: 18),
                          ),
                          child: const Text('FALSO', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                        ),
                      ),
                    ],
                  ),
                  if (_answered) ...[
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isCorrect ? const Color(0xFFE8F7EF) : const Color(0xFFFFF0F0),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        isCorrect
                            ? 'Risposta corretta ✓'
                            : 'Risposta sbagliata ✕ — apri l’aiuto per capire meglio.',
                        style: TextStyle(
                          color: isCorrect ? const Color(0xFF176B46) : const Color(0xFF992F2F),
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _next,
                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 13),
                          child: Text('Prossima domanda'),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TrafficSign extends StatelessWidget {
  const TrafficSign({super.key, required this.type});
  final SignType type;

  @override
  Widget build(BuildContext context) {
    final child = switch (type) {
      SignType.stop => const Text('STOP', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22)),
      SignType.speed => const Text('50', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 36)),
      SignType.belt => const Icon(Icons.airline_seat_recline_normal, color: Colors.white, size: 48),
      SignType.curve => const Icon(Icons.turn_right, size: 48),
      SignType.noOvertaking => const Icon(Icons.directions_car, size: 42),
    };

    final color = type == SignType.belt ? const Color(0xFF1E63C4) : Colors.white;
    final borderColor = type == SignType.belt ? const Color(0xFF1E63C4) : const Color(0xFFD62828);

    return Container(
      height: 155,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFEEF3F9),
        borderRadius: BorderRadius.circular(18),
      ),
      alignment: Alignment.center,
      child: Container(
        width: 104,
        height: 104,
        decoration: BoxDecoration(
          color: type == SignType.stop ? const Color(0xFFD62828) : color,
          shape: BoxShape.circle,
          border: Border.all(color: borderColor, width: type == SignType.belt ? 0 : 10),
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}

class HelpSheet extends StatelessWidget {
  const HelpSheet({super.key, required this.question});
  final Question question;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 0, 18, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Aiuto Bengali', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
            const SizedBox(height: 4),
            const Text('Leggi solo se serve'),
            const SizedBox(height: 14),
            _HelpBlock(title: 'বাংলা অর্থ', text: question.bengali),
            _HelpBlock(title: 'সহজ ব্যাখ্যা', text: question.explanation),
            _HelpBlock(title: 'Exam Tip', text: question.tip),
          ],
        ),
      ),
    );
  }
}

class _HelpBlock extends StatelessWidget {
  const _HelpBlock({required this.title, required this.text});
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          Text(text),
        ],
      ),
    );
  }
}

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.score, required this.total});
  final int score;
  final int total;

  @override
  Widget build(BuildContext context) {
    final percent = ((score / total) * 100).round();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  children: [
                    Text(percent >= 80 ? '🏆' : '🚘', style: const TextStyle(fontSize: 60)),
                    const SizedBox(height: 12),
                    Text(
                      percent >= 80 ? 'Ottimo lavoro!' : 'Continua a praticare',
                      style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: 160,
                      height: 160,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CircularProgressIndicator(value: percent / 100, strokeWidth: 14),
                          Text('$percent%', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text('Hai risposto correttamente a $score domande su $total.'),
                    const SizedBox(height: 22),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () => Navigator.of(context).pushReplacement(
                          MaterialPageRoute(builder: (_) => const QuizScreen()),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 13),
                          child: Text('Riprova'),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 13),
                          child: Text('Torna indietro'),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.darkMode,
    required this.onToggleTheme,
    required this.onOpenJourney,
  });

  final bool darkMode;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenJourney;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Container(
          color: const Color(0xFF0D1F3C),
          padding: const EdgeInsets.fromLTRB(18, 36, 18, 58),
          child: const SafeArea(
            bottom: false,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 43,
                  backgroundColor: Color(0xFFF2BD49),
                  child: Text('M', style: TextStyle(color: Color(0xFF0D1F3C), fontSize: 32, fontWeight: FontWeight.w900)),
                ),
                SizedBox(height: 12),
                Text('Monjur', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
                Text('Studente Patente B', style: TextStyle(color: Color(0xFFD6E1F2))),
              ],
            ),
          ),
        ),
        Transform.translate(
          offset: const Offset(0, -34),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              children: [
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(18),
                    child: Row(
                      children: [
                        Expanded(child: _StatCard(value: '68%', label: 'Precisione')),
                        SizedBox(width: 10),
                        Expanded(child: _StatCard(value: '142', label: 'Domande')),
                        SizedBox(width: 10),
                        Expanded(child: _StatCard(value: '3', label: 'Streak')),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                _ProfileMenu(icon: Icons.route_outlined, title: 'Il mio percorso', onTap: onOpenJourney),
                _ProfileMenu(icon: Icons.star_border, title: 'Domande salvate', onTap: () {}),
                _ProfileMenu(icon: Icons.download_outlined, title: 'Modalità offline', onTap: () {}),
                _ProfileMenu(
                  icon: darkMode ? Icons.light_mode : Icons.dark_mode,
                  title: darkMode ? 'Modalità chiara' : 'Modalità scura',
                  onTap: onToggleTheme,
                ),
                _ProfileMenu(icon: Icons.info_outline, title: 'Informazioni', onTap: () {}),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ProfileMenu extends StatelessWidget {
  const _ProfileMenu({required this.icon, required this.title, required this.onTap});
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}

enum TopicStatus { done, active, locked }
enum SignType { noOvertaking, stop, speed, belt, curve }

class Topic {
  const Topic({
    required this.icon,
    required this.italian,
    required this.bengali,
    required this.count,
    required this.status,
  });

  final String icon;
  final String italian;
  final String bengali;
  final int count;
  final TopicStatus status;
}

class Question {
  const Question({
    required this.topic,
    required this.italian,
    required this.answer,
    required this.bengali,
    required this.explanation,
    required this.tip,
    required this.sign,
  });

  final String topic;
  final String italian;
  final bool answer;
  final String bengali;
  final String explanation;
  final String tip;
  final SignType sign;
}

const topics = <Topic>[
  Topic(icon: '⚠️', italian: 'Segnali di pericolo', bengali: 'বিপদসংকেত', count: 48, status: TopicStatus.done),
  Topic(icon: '⛔', italian: 'Segnali di divieto', bengali: 'নিষেধাজ্ঞার চিহ্ন', count: 62, status: TopicStatus.done),
  Topic(icon: '🛑', italian: 'Precedenza', bengali: 'অগ্রাধিকার', count: 54, status: TopicStatus.active),
  Topic(icon: '🚗', italian: 'Velocità', bengali: 'গতিসীমা', count: 38, status: TopicStatus.locked),
  Topic(icon: '🅿️', italian: 'Fermata e sosta', bengali: 'থামা ও পার্কিং', count: 46, status: TopicStatus.locked),
  Topic(icon: '🛣️', italian: 'Autostrada', bengali: 'মহাসড়ক', count: 34, status: TopicStatus.locked),
  Topic(icon: '🦺', italian: 'Sicurezza stradale', bengali: 'সড়ক নিরাপত্তা', count: 42, status: TopicStatus.locked),
  Topic(icon: '🔧', italian: 'Meccanica del veicolo', bengali: 'গাড়ির যন্ত্রাংশ', count: 35, status: TopicStatus.locked),
];

const questions = <Question>[
  Question(
    topic: 'Segnali di divieto',
    italian: 'È vietato il sorpasso nei tunnel.',
    answer: true,
    bengali: 'টানেলের ভিতরে ওভারটেক করা নিষিদ্ধ।',
    explanation: 'এই বাক্যে “vietato” মানে নিষিদ্ধ এবং “sorpasso” মানে ওভারটেক।',
    tip: 'Vietato = নিষিদ্ধ. Sorpasso = ওভারটেক. Tunnel = টানেল.',
    sign: SignType.noOvertaking,
  ),
  Question(
    topic: 'Precedenza',
    italian: 'In presenza del segnale STOP è obbligatorio fermarsi.',
    answer: true,
    bengali: 'STOP চিহ্ন থাকলে সম্পূর্ণ থামা বাধ্যতামূলক।',
    explanation: 'STOP চিহ্নে শুধু গতি কমানো যথেষ্ট নয়; গাড়ি সম্পূর্ণ থামাতে হয়।',
    tip: 'Obbligatorio = বাধ্যতামূলক. Fermarsi = থামা.',
    sign: SignType.stop,
  ),
  Question(
    topic: 'Velocità',
    italian: 'La velocità deve essere adeguata alle condizioni della strada.',
    answer: true,
    bengali: 'রাস্তার অবস্থার সঙ্গে মিলিয়ে গতি নিয়ন্ত্রণ করতে হবে।',
    explanation: 'আইনগত সীমার নিচেও বৃষ্টি, কুয়াশা বা যানজটের কারণে গতি কমাতে হতে পারে।',
    tip: 'Adeguata = উপযুক্ত. Condizioni della strada = রাস্তার অবস্থা.',
    sign: SignType.speed,
  ),
  Question(
    topic: 'Sicurezza',
    italian: 'La cintura di sicurezza non è necessaria nei tragitti brevi.',
    answer: false,
    bengali: 'স্বল্প দূরত্বে সিটবেল্ট প্রয়োজন নেই—এই কথাটি ভুল।',
    explanation: 'যাত্রা ছোট বা বড় যাই হোক, সিটবেল্ট ব্যবহার করতে হয়।',
    tip: 'Cintura di sicurezza = সিটবেল্ট. Tragitti brevi = স্বল্প দূরত্বের যাত্রা.',
    sign: SignType.belt,
  ),
  Question(
    topic: 'Segnali di pericolo',
    italian: 'Il segnale raffigurato preannuncia una curva pericolosa a destra.',
    answer: true,
    bengali: 'চিহ্নটি সামনে ডানদিকে বিপজ্জনক বাঁক নির্দেশ করে।',
    explanation: 'Preannuncia মানে আগে থেকে সতর্ক করে।',
    tip: 'Curva pericolosa = বিপজ্জনক বাঁক. A destra = ডানদিকে.',
    sign: SignType.curve,
  ),
];
 
