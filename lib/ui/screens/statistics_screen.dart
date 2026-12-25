import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/game_provider.dart';
import '../../models/global_stat.dart';
import '../../models/hall_of_fame.dart';
import '../../services/isar_service.dart';
import '../theme/togo_styles.dart';
import 'package:isar/isar.dart';
import 'package:intl/intl.dart';

class StatisticsScreen extends ConsumerStatefulWidget {
  const StatisticsScreen({super.key});

  @override
  ConsumerState<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends ConsumerState<StatisticsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String? _player1;
  String? _player2;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isarService = ref.watch(isarServiceProvider);

    return Scaffold(
      backgroundColor: TogoColors.surface,
      body: Stack(
        children: [
          Positioned(top: -100, left: -100, child: _GlowCircle(color: TogoColors.yellow.withOpacity(0.05), size: 400)),
          SafeArea(
            child: OrientationBuilder(
              builder: (context, orientation) {
                if (orientation == Orientation.portrait) {
                  return _buildPortraitLayout(isarService);
                } else {
                  return _buildLandscapeLayout(isarService);
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPortraitLayout(IsarService isarService) {
    return Column(
      children: [
        _buildAppBar(context),
        _buildCustomTabBar(),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildLeaderboard(isarService),
              _buildRivalry(isarService),
              _buildFunStats(isarService),
              _buildHallOfFame(isarService),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLandscapeLayout(IsarService isarService) {
    return Row(
      children: [
        Container(
          width: 120,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Column(
              children: [
                IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white70), onPressed: () => Navigator.pop(context)),
                const SizedBox(height: 20),
                _buildVerticalTab(0, 'RANG', Icons.emoji_events_rounded),
                const SizedBox(height: 12),
                _buildVerticalTab(1, 'DUELS', Icons.compare_arrows_rounded),
                const SizedBox(height: 12),
                _buildVerticalTab(2, 'FUN', Icons.auto_awesome_rounded),
                const SizedBox(height: 12),
                _buildVerticalTab(3, 'LE PANTHÉON', Icons.workspace_premium_rounded),
              ],
            ),
          ),
        ),
        VerticalDivider(color: Colors.white.withOpacity(0.05), width: 1),
        Expanded(
          child: AnimatedBuilder(
            animation: _tabController,
            builder: (context, _) {
              switch (_tabController.index) {
                case 0: return _buildLeaderboard(isarService);
                case 1: return _buildRivalry(isarService);
                case 2: return _buildFunStats(isarService);
                case 3: return _buildHallOfFame(isarService);
                default: return const SizedBox();
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildVerticalTab(int index, String label, IconData icon) {
    final isSelected = _tabController.index == index;
    return GestureDetector(
      onTap: () => setState(() => _tabController.index = index),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: TogoStyles.glassDecoration(
          glowColor: isSelected ? TogoColors.yellow : null,
          opacity: isSelected ? 0.1 : 0.02,
          radius: 16,
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? TogoColors.yellow : Colors.white24, size: 20),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(color: isSelected ? Colors.white : Colors.white24, fontSize: 8, fontWeight: FontWeight.bold, letterSpacing: 1)),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(24, 24, 24, 16),
      child: Row(
        children: [
          Expanded(
            child: Text('STATISTIQUES', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900, letterSpacing: -1), overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(4),
      decoration: TogoStyles.glassDecoration(radius: 16, opacity: 0.05),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        isScrollable: true,
        labelColor: TogoColors.yellow,
        unselectedLabelColor: Colors.white38,
        dividerColor: Colors.transparent,
        tabs: const [
          Tab(text: 'RANG'),
          Tab(text: 'DUELS'),
          Tab(text: 'FUN'),
          Tab(text: 'PANTHÉON'),
        ],
      ),
    );
  }

  Widget _buildHallOfFame(IsarService isarService) {
    return FutureBuilder<HallOfFame>(
      future: isarService.getHallOfFame(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        final hof = snapshot.data!;

        return ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Text('RECORDS LÉGENDAIRES', style: TextStyle(color: TogoColors.yellow, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 4), textAlign: TextAlign.center),
            const SizedBox(height: 24),
            
            _buildRecordCard(
              "L'INVINCIBLE", 
              hof.invinciblePlayerName ?? "Personne", 
              "${hof.maxConsecutiveWinsAllTime} victoires de suite",
              hof.invincibleDate,
              TogoColors.yellow,
              Icons.shield_rounded
            ),
            const SizedBox(height: 16),
            
            _buildRecordCard(
              "LE BOURREAU SUPRÊME", 
              hof.maxPointsPlayerName ?? "Personne", 
              "+${hof.maxPointsInOneRound} points en 1 round",
              hof.maxPointsDate,
              TogoColors.red,
              Icons.gavel_rounded
            ),
            const SizedBox(height: 16),

            _buildRecordCard(
              "MARATHONIENS", 
              "Tous les joueurs", 
              "${hof.longestMatchRounds} rounds disputés",
              hof.longestMatchDate,
              TogoColors.green,
              Icons.timer_rounded
            ),
            const SizedBox(height: 16),

            _buildRecordCard(
              "LE DERNIER SURVIVANT", 
              hof.lastSurvivorName ?? "Personne", 
              "Gagné à 1pt de l'élimination",
              hof.lastSurvivorDate,
              Colors.blue,
              Icons.heart_broken_rounded
            ),
          ],
        );
      },
    );
  }

  Widget _buildRecordCard(String title, String name, String stat, DateTime? date, Color color, IconData icon) {
    String dateStr = date != null ? DateFormat('dd/MM/yyyy').format(date) : "Aucune date";
    
    return Container(
      decoration: TogoStyles.glassDecoration(glowColor: color.withOpacity(0.3)),
      child: TogoStyles.glassEffect(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                    child: Icon(icon, color: color, size: 24),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 10, letterSpacing: 1)),
                        Text(name.toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18)),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(height: 32, color: Colors.white10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(stat, style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, fontSize: 13)),
                  Text(dateStr, style: const TextStyle(color: Colors.white10, fontSize: 10, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFunStats(IsarService isarService) {
    return FutureBuilder<List<GlobalStat>>(
      future: isarService.isar.globalStats.where().findAll(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        final stats = snapshot.data!;
        if (stats.isEmpty) return const _EmptyState(message: 'Aucune donnée');

        final magnet = stats.reduce((a, b) => a.hugeRoundsIntake > b.hugeRoundsIntake ? a : b);
        final second = stats.reduce((a, b) => a.secondPlaceFinishes > b.secondPlaceFinishes ? a : b);
        final looser = stats.reduce((a, b) => a.timesEliminated > b.timesEliminated ? a : b);

        return ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Text('LE MUR DE LA HONTE', style: TextStyle(color: TogoColors.red, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 4), textAlign: TextAlign.center),
            const SizedBox(height: 24),
            if (magnet.hugeRoundsIntake > 0)
              _buildFunGlassCard("L'AIMANT À JOKERS", magnet.playerName, "${magnet.hugeRoundsIntake} rounds à +50 pts", Colors.purple, Icons.layers),
            const SizedBox(height: 16),
            if (second.secondPlaceFinishes > 0)
              _buildFunGlassCard("L'ÉTERNEL SECOND", second.playerName, "${second.secondPlaceFinishes} fois deuxième", Colors.blue, Icons.timer_3),
            const SizedBox(height: 16),
            if (looser.timesEliminated > 0)
              _buildFunGlassCard("LA CIBLE PRÉFÉRÉE", looser.playerName, "${looser.timesEliminated} éliminations", TogoColors.red, Icons.gps_fixed),
          ],
        );
      },
    );
  }

  Widget _buildFunGlassCard(String title, String name, String stat, Color color, IconData icon) {
    return Container(
      decoration: TogoStyles.glassDecoration(glowColor: color.withOpacity(0.3)),
      child: TogoStyles.glassEffect(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                children: [
                  Icon(icon, color: color, size: 32),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 10, letterSpacing: 1)),
                        Text(name.toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22)),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(height: 32, color: Colors.white10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(stat, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
                  const Icon(Icons.sentiment_very_dissatisfied, color: Colors.white10, size: 16),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLeaderboard(IsarService isarService) {
    return FutureBuilder<List<GlobalStat>>(
      future: isarService.getTopPlayers(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        final stats = snapshot.data ?? [];
        if (stats.isEmpty) return const _EmptyState(message: 'Aucun joueur classé');

        return ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: stats.length,
          itemBuilder: (context, index) => _buildStatGlassCard(stats[index], index),
        );
      },
    );
  }

  Widget _buildStatGlassCard(GlobalStat stat, int index) {
    final isTop3 = index < 3;
    final color = index == 0 ? TogoColors.yellow : (index == 1 ? Colors.white70 : (index == 2 ? Colors.orange : Colors.white24));

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: TogoStyles.glassDecoration(glowColor: isTop3 ? color : null),
      child: TogoStyles.glassEffect(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 32, height: 32,
                    decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle, border: Border.all(color: color.withOpacity(0.5))),
                    child: Center(child: Text('${index + 1}', style: TextStyle(color: color, fontWeight: FontWeight.bold))),
                  ),
                  const SizedBox(width: 16),
                  Expanded(child: Text(stat.playerName.toUpperCase(), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white))),
                  Text('${stat.totalWins}', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: color)),
                ],
              ),
              const Divider(height: 32, color: Colors.white10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildMiniStat('MATCHS', '${stat.totalSessions}'),
                  _buildMiniStat('SÉRIE', '🔥${stat.maxConsecutiveWins}'),
                  _buildMiniStat('POINTS', '${stat.totalPoints}'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMiniStat(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 14)),
        Text(label, style: const TextStyle(color: Colors.white24, fontSize: 8, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildRivalry(IsarService isarService) {
    return FutureBuilder<List<GlobalStat>>(
      future: isarService.getTopPlayers(),
      builder: (context, snapshot) {
        final players = snapshot.data ?? [];
        if (players.length < 2) return const _EmptyState(message: 'Besoin de 2 joueurs');

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              _buildRivalryPickers(players),
              const SizedBox(height: 48),
              if (_player1 != null && _player2 != null && _player1 != _player2)
                _buildRivalryResults(isarService, _player1!, _player2!)
              else
                const Text('SÉLECTIONNEZ DEUX RIVAUX', style: TextStyle(color: Colors.white10, fontWeight: FontWeight.w900, letterSpacing: 2)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRivalryPickers(List<GlobalStat> players) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Expanded(child: _buildPlayerPicker(players, _player1, (v) => setState(() => _player1 = v))),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text('VS', style: TextStyle(color: TogoColors.red, fontWeight: FontWeight.w900, fontSize: 24)),
        ),
        Expanded(child: _buildPlayerPicker(players, _player2, (v) => setState(() => _player2 = v))),
      ],
    );
  }

  Widget _buildPlayerPicker(List<GlobalStat> players, String? selected, Function(String?) onSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: TogoStyles.glassDecoration(radius: 12),
      child: DropdownButton<String>(
        isExpanded: true,
        value: selected,
        hint: const Text('Joueur', style: TextStyle(color: Colors.white24, fontSize: 12)),
        dropdownColor: TogoColors.surface,
        underline: const SizedBox(),
        items: players.map((p) => DropdownMenuItem(value: p.playerName, child: Text(p.playerName.toUpperCase(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)))).toList(),
        onChanged: onSelected,
      ),
    );
  }

  Widget _buildRivalryResults(IsarService isar, String p1, String p2) {
    return FutureBuilder<Map<String, dynamic>>(
      future: isar.getHeadToHeadStats(p1, p2),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const CircularProgressIndicator();
        final data = snapshot.data!;
        if (data['commonSessions'] == 0) return const Text('AUCUN MATCH COMMUN', style: TextStyle(color: TogoColors.red, fontSize: 10, fontWeight: FontWeight.bold));

        final r1 = double.parse(data['winRate1']);
        return Column(
          children: [
            Text('${data['commonSessions']} MATCHS COMMUNS', style: const TextStyle(color: Colors.white24, fontSize: 10, fontWeight: FontWeight.bold)),
            const SizedBox(height: 32),
            _buildWinRateBar(r1, data['winRate1'], data['winRate2']),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildRivalryScoreCard(p1, '${data['player1Wins']}', TogoColors.green),
                _buildRivalryScoreCard(p2, '${data['player2Wins']}', TogoColors.red),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildWinRateBar(double r1, String rate1, String rate2) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('$rate1%', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: TogoColors.green)),
            Text('$rate2%', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: TogoColors.red)),
          ],
        ),
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(value: r1 / 100, minHeight: 12, backgroundColor: TogoColors.red, color: TogoColors.green),
        ),
      ],
    );
  }

  Widget _buildRivalryScoreCard(String name, String wins, Color color) {
    return Container(
      width: 120,
      padding: const EdgeInsets.all(16),
      decoration: TogoStyles.glassDecoration(glowColor: color),
      child: Column(
        children: [
          Text(name.toUpperCase(), style: const TextStyle(color: Colors.white38, fontSize: 8, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis),
          Text(wins, style: TextStyle(color: color, fontSize: 32, fontWeight: FontWeight.w900)),
          const Text('WINS', style: TextStyle(color: Colors.white24, fontSize: 8, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String message;
  const _EmptyState({required this.message});
  @override
  Widget build(BuildContext context) {
    return Center(child: Text(message, style: const TextStyle(color: Colors.white10, fontWeight: FontWeight.w900, letterSpacing: 2)));
  }
}

class _GlowCircle extends StatelessWidget {
  final Color color;
  final double size;
  const _GlowCircle({required this.color, required this.size});
  @override
  Widget build(BuildContext context) {
    return Container(width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, boxShadow: [BoxShadow(color: color, blurRadius: size / 2, spreadRadius: 0)]));
  }
}
