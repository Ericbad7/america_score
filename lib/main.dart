import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'services/isar_service.dart';
import 'providers/game_provider.dart';
import 'ui/screens/game_setup_screen.dart';
import 'ui/screens/game_board_screen.dart';
import 'ui/screens/statistics_screen.dart';
import 'ui/screens/settings_screen.dart';
import 'models/game_session.dart';
import 'ui/theme/togo_styles.dart';
import 'ui/widgets/togo_button.dart';
import 'package:google_fonts/google_fonts.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final isarService = IsarService();
  await isarService.init();

  runApp(
    ProviderScope(
      overrides: [isarServiceProvider.overrideWithValue(isarService)],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'America Score',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: TogoColors.surface,
        colorScheme: const ColorScheme.dark(
          primary: TogoColors.green,
          secondary: TogoColors.yellow,
          error: TogoColors.red,
        ),
        textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme),
        useMaterial3: true,
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;
  final List<Widget> _screens = [
    const HomeScreen(),
    const StatisticsScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: TogoColors.surface,
          border: Border(top: BorderSide(color: Colors.white.withOpacity(0.05))),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          backgroundColor: TogoColors.surface,
          selectedItemColor: TogoColors.yellow,
          unselectedItemColor: Colors.white24,
          showUnselectedLabels: false,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10, letterSpacing: 1),
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'ACCUEIL'),
            BottomNavigationBarItem(icon: Icon(Icons.leaderboard_rounded), label: 'STATS'),
            BottomNavigationBarItem(icon: Icon(Icons.settings_rounded), label: 'RÉGLAGES'),
          ],
        ),
      ),
    );
  }
}

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sessionsAsync = ref.watch(recentSessionsProvider);

    return Scaffold(
      backgroundColor: TogoColors.surface,
      body: Stack(
        children: [
          Positioned(top: -100, right: -100, child: _GlowCircle(color: TogoColors.green.withOpacity(0.15), size: 400)),
          Positioned(bottom: -50, left: -50, child: _GlowCircle(color: TogoColors.red.withOpacity(0.1), size: 300)),
          
          SafeArea(
            child: OrientationBuilder(
              builder: (context, orientation) {
                if (orientation == Orientation.portrait) {
                  return _buildPortraitLayout(sessionsAsync);
                } else {
                  return _buildLandscapeLayout(sessionsAsync);
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPortraitLayout(AsyncValue<List<GameSession>> sessionsAsync) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      physics: const BouncingScrollPhysics(),
      children: [
        const SizedBox(height: 40),
        _buildHeader(),
        const SizedBox(height: 60),
        _buildMainCard(context),
        const SizedBox(height: 48),
        _buildSectionTabs(),
        const SizedBox(height: 20),
        _buildSessionsList(sessionsAsync),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildLandscapeLayout(AsyncValue<List<GameSession>> sessionsAsync) {
    return Row(
      children: [
        Expanded(
          flex: 4,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: 32),
                _buildMainCard(context),
              ],
            ),
          ),
        ),
        VerticalDivider(color: Colors.white.withOpacity(0.05), width: 1),
        Expanded(
          flex: 5,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: _buildSectionTabs(),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [_buildSessionsList(sessionsAsync)],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSessionsList(AsyncValue<List<GameSession>> sessionsAsync) {
    return sessionsAsync.when(
      loading: () => const Center(child: Padding(padding: EdgeInsets.all(40.0), child: CircularProgressIndicator(color: TogoColors.yellow))),
      error: (e, __) => Text('Erreur: $e'),
      data: (sessions) {
        final ongoing = sessions.where((s) => s.status == SessionStatus.ongoing).toList().reversed.toList();
        final completed = sessions.where((s) => s.status == SessionStatus.completed).toList().reversed.toList();

        return AnimatedBuilder(
          animation: _tabController,
          builder: (context, _) {
            final list = _tabController.index == 0 ? ongoing : completed;
            if (list.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 60),
                  child: Text(
                    _tabController.index == 0 ? 'AUCUNE PARTIE EN COURS' : 'AUCUNE PARTIE TERMINÉE',
                    style: const TextStyle(color: Colors.white10, fontWeight: FontWeight.w900, letterSpacing: 2, fontSize: 12),
                  ),
                ),
              );
            }
            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: list.length,
              itemBuilder: (context, i) => _SessionTile(session: list[i]),
            );
          },
        );
      },
    );
  }

  Widget _buildSectionTabs() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: TogoStyles.glassDecoration(radius: 16, opacity: 0.05),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
        labelColor: TogoColors.yellow,
        unselectedLabelColor: Colors.white30,
        labelStyle: const TextStyle(fontWeight: FontWeight.w900, fontSize: 10, letterSpacing: 2),
        dividerColor: Colors.transparent,
        tabs: const [Tab(text: 'EN COURS'), Tab(text: 'TERMINÉES')],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(child: Image.asset('assets/images/logo.png', height: 60)),
            const SizedBox(width: 16),
            _buildSeasonBadge(),
          ],
        ),
        const SizedBox(height: 24),
        const FittedBox(fit: BoxFit.scaleDown, child: Text('AMERICA', style: TogoStyles.titleStyle)),
        const FittedBox(fit: BoxFit.scaleDown, child: Text('SCORE.', style: TogoStyles.titleStyle)),
        const SizedBox(height: 12),
        Container(
          height: 3, width: 60,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [TogoColors.green, TogoColors.yellow, TogoColors.red]),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }

  Widget _buildSeasonBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: TogoStyles.glassDecoration(radius: 50, glowColor: TogoColors.yellow),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star, color: TogoColors.yellow, size: 12),
          SizedBox(width: 6),
          Text('EDITION 2026', style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
        ],
      ),
    );
  }

  Widget _buildMainCard(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const GameSetupScreen())),
      child: Container(
        height: 180, width: double.infinity,
        decoration: TogoStyles.glassDecoration(glowColor: TogoColors.green),
        child: TogoStyles.glassEffect(
          child: Stack(
            children: [
              Positioned(right: -20, bottom: -20, child: Icon(Icons.play_circle_filled_rounded, size: 140, color: Colors.white.withOpacity(0.05))),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('NOUVELLE', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900)),
                    const Text('PARTIE', style: TextStyle(color: TogoColors.green, fontSize: 32, fontWeight: FontWeight.w900)),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(color: TogoColors.green, borderRadius: BorderRadius.circular(12)),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('LANCER', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward_rounded, size: 16),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SessionTile extends ConsumerWidget {
  final GameSession session;
  const _SessionTile({required this.session});

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: TogoColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: BorderSide(color: TogoColors.red.withOpacity(0.2))),
        title: const Text('SUPPRIMER ?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 2)),
        content: Text('Voulez-vous vraiment supprimer la partie #${session.id} ? Cette action est irréversible.', style: const TextStyle(color: Colors.white70)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('ANNULER', style: TextStyle(color: Colors.grey))),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('SUPPRIMER', style: TextStyle(color: TogoColors.red, fontWeight: FontWeight.bold))),
        ],
      ),
    );

    if (confirm == true) {
      await ref.read(isarServiceProvider).deleteSession(session.id);
      ref.invalidate(recentSessionsProvider);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isOngoing = session.status == SessionStatus.ongoing;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: TogoStyles.glassDecoration(glowColor: isOngoing ? TogoColors.yellow : Colors.white10),
      child: TogoStyles.glassEffect(
        child: ListTile(
          onTap: () async {
            await ref.read(gameSessionProvider.notifier).loadSession(session.id);
            if (context.mounted) Navigator.push(context, MaterialPageRoute(builder: (_) => const GameBoardScreen()));
          },
          title: Text('PARTIE #${session.id}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 14)),
          subtitle: Text('${session.players.length} JOUEURS • ROUND ${session.history.length}', style: const TextStyle(color: Colors.white38, fontSize: 10, letterSpacing: 1)),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.delete_outline_rounded, color: Colors.white24, size: 20),
                onPressed: () => _confirmDelete(context, ref),
              ),
              Icon(isOngoing ? Icons.play_arrow_rounded : Icons.check_circle_outline, color: isOngoing ? TogoColors.yellow : Colors.white24),
            ],
          ),
        ),
      ),
    );
  }
}

class _GlowCircle extends StatelessWidget {
  final Color color; final double size;
  const _GlowCircle({required this.color, required this.size});
  @override
  Widget build(BuildContext context) {
    return Container(width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, boxShadow: [BoxShadow(color: color, blurRadius: size / 2, spreadRadius: 0)]));
  }
}
