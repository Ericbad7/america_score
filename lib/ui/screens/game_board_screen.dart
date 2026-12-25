import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:confetti/confetti.dart';
import 'package:animated_digit/animated_digit.dart';
import '../../models/game_session.dart';
import '../../models/game_rule.dart';
import '../../providers/game_provider.dart';
import '../theme/togo_styles.dart';
import 'point_entry_screen.dart';
import 'history_screen.dart';
import 'session_stats_screen.dart';

import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'dart:io';
import '../widgets/score_share_card.dart';
import '../../services/badge_engine.dart';

class GameBoardScreen extends ConsumerStatefulWidget {
  const GameBoardScreen({super.key});

  @override
  ConsumerState<GameBoardScreen> createState() => _GameBoardScreenState();
}

class _GameBoardScreenState extends ConsumerState<GameBoardScreen> {
  late ConfettiController _confettiController;
  final ScreenshotController _screenshotController = ScreenshotController();
  bool _isSortedByScore = false;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 10));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  Future<void> _shareResult(GameSession session) async {
    final winner = session.players.where((p) => !p.isEliminated).firstOrNull ??
        session.players.reduce((a, b) => a.score < b.score ? a : b);

    final image = await _screenshotController.captureFromWidget(
      ScoreShareCard(session: session, winner: winner),
    );

    final directory = await getTemporaryDirectory();
    final imagePath = await File('${directory.path}/score_share.png').create();
    await imagePath.writeAsBytes(image);

    await Share.shareXFiles([XFile(imagePath.path)], text: 'Résultats America Score ! 🇹🇬');
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(gameSessionProvider);

    if (session == null) {
      return const Scaffold(body: Center(child: Text('Session introuvable')));
    }

    if (session.status == SessionStatus.completed) {
      _confettiController.play();
    }

    final players = session.players.toList();
    if (_isSortedByScore) {
      players.sort((a, b) {
        if (a.isEliminated && !b.isEliminated) return 1;
        if (!a.isEliminated && b.isEliminated) return -1;
        return (session.rule.value?.mode == GameMode.winCount) 
            ? b.score.compareTo(a.score) 
            : a.score.compareTo(b.score);
      });
    }

    return Scaffold(
      backgroundColor: TogoColors.surface,
      body: Stack(
        children: [
          Positioned(top: -100, right: -100, child: _GlowCircle(color: TogoColors.green.withOpacity(0.1), size: 400)),
          
          SafeArea(
            child: OrientationBuilder(
              builder: (context, orientation) {
                if (orientation == Orientation.portrait) {
                  return _buildPortraitLayout(session, players);
                } else {
                  return _buildLandscapeLayout(session, players);
                }
              },
            ),
          ),
          
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: true,
              colors: const [TogoColors.green, TogoColors.yellow, TogoColors.red],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPortraitLayout(GameSession session, List<dynamic> players) {
    return Column(
      children: [
        _buildCustomAppBar(context, session),
        _buildHeader(session),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 120),
            itemCount: players.length,
            itemBuilder: (context, index) => _buildPlayerGlassCard(players[index], session, index),
          ),
        ),
        _buildBottomAction(session),
      ],
    );
  }

  Widget _buildLandscapeLayout(GameSession session, List<dynamic> players) {
    return Row(
      children: [
        Expanded(
          flex: 6,
          child: Column(
            children: [
              _buildCustomAppBar(context, session),
              _buildHeader(session),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                  itemCount: players.length,
                  itemBuilder: (context, index) => _buildPlayerGlassCard(players[index], session, index),
                ),
              ),
            ],
          ),
        ),
        VerticalDivider(color: Colors.white.withOpacity(0.05), width: 1),
        Expanded(
          flex: 4,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildLandscapeSummary(session),
                const Spacer(),
                _buildBottomAction(session, isLandscape: true),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLandscapeSummary(GameSession session) {
    final activeCount = session.players.where((p) => !p.isEliminated).length;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: TogoStyles.glassDecoration(glowColor: TogoColors.yellow),
      child: TogoStyles.glassEffect(
        child: Column(
          children: [
            const Icon(Icons.info_outline_rounded, color: TogoColors.yellow, size: 32),
            const SizedBox(height: 12),
            Text('$activeCount JOUEURS ACTIFS', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 14)),
            Text('MODE ${session.rule.value?.mode == GameMode.pointsCumul ? "POINTS" : "MANCHES"}', style: const TextStyle(color: Colors.white24, fontSize: 10, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomAppBar(BuildContext context, GameSession session) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white70),
            onPressed: () => Navigator.pop(context),
          ),
          const Spacer(),
          _buildActionIcon(Icons.history_rounded, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryScreen()))),
          const SizedBox(width: 12),
          _buildActionIcon(Icons.analytics_rounded, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SessionStatsScreen()))),
          const SizedBox(width: 12),
          _buildActionIcon(Icons.undo_rounded, () => ref.read(gameSessionProvider.notifier).undoRound(), color: TogoColors.red),
        ],
      ),
    );
  }

  Widget _buildActionIcon(IconData icon, VoidCallback onTap, {Color color = Colors.white70}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: TogoStyles.glassDecoration(radius: 12, opacity: 0.05),
        child: Icon(icon, color: color, size: 20),
      ),
    );
  }

  Widget _buildHeader(GameSession session) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('MATCH EN COURS', style: TextStyle(color: Colors.white24, fontWeight: FontWeight.w900, fontSize: 10, letterSpacing: 2)),
                const SizedBox(height: 4),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text('ROUND ${session.history.length + 1}', style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          GestureDetector(
            onTap: () => setState(() => _isSortedByScore = !_isSortedByScore),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: TogoStyles.glassDecoration(radius: 50, glowColor: _isSortedByScore ? TogoColors.yellow : null),
              child: Row(
                children: [
                  Icon(_isSortedByScore ? Icons.sort_rounded : Icons.reorder_rounded, size: 14, color: _isSortedByScore ? TogoColors.yellow : Colors.white38),
                  const SizedBox(width: 6),
                  Text(_isSortedByScore ? 'RANG' : 'ORDRE', style: TextStyle(color: _isSortedByScore ? Colors.white : Colors.white38, fontSize: 10, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayerGlassCard(dynamic player, GameSession session, int index) {
    final isEliminated = player.isEliminated;
    final quota = session.rule.value?.quota;
    final isLeader = _isSortedByScore && index == 0 && !isEliminated;
    
    Color glowColor = Colors.transparent;
    if (quota != null && !isEliminated) {
      final ratio = player.score / quota;
      if (ratio > 0.8) glowColor = TogoColors.red;
      else if (ratio > 0.6) glowColor = TogoColors.yellow;
      else if (isLeader) glowColor = TogoColors.green;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: TogoStyles.glassDecoration(glowColor: isEliminated ? null : glowColor, opacity: isEliminated ? 0.02 : 0.08),
      child: TogoStyles.glassEffect(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              _buildPlayerAvatar(player, index, isEliminated, glowColor),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(player.name.toUpperCase(), style: TextStyle(color: isEliminated ? Colors.white24 : Colors.white, fontWeight: FontWeight.w900, fontSize: 16, decoration: isEliminated ? TextDecoration.lineThrough : null)),
                    if (!isEliminated) _buildBadges(player.currentBadges),
                    if (isEliminated) const Text('ÉLIMINÉ', style: TextStyle(color: TogoColors.red, fontSize: 8, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              AnimatedDigitWidget(
                value: player.score,
                textStyle: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: isEliminated ? Colors.white10 : (glowColor == Colors.transparent ? Colors.white : glowColor)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlayerAvatar(dynamic player, int index, bool isEliminated, Color glowColor) {
    return Stack(
      alignment: Alignment.center,
      children: [
        if (player.consecutiveWins >= 3 && !isEliminated) const _GlowCircle(color: TogoColors.yellow, size: 40),
        Container(
          width: 40, height: 40,
          decoration: BoxDecoration(color: isEliminated ? Colors.white10 : _getTogoColor(index).withOpacity(0.2), shape: BoxShape.circle, border: Border.all(color: isEliminated ? Colors.white10 : _getTogoColor(index).withOpacity(0.5), width: 2)),
          child: Center(child: Text(player.consecutiveWins >= 3 ? '🔥' : '${index + 1}', style: TextStyle(color: isEliminated ? Colors.white24 : _getTogoColor(index), fontWeight: FontWeight.bold, fontSize: 12))),
        ),
      ],
    );
  }

  Widget _buildBadges(List<String> badgeIds) {
    if (badgeIds.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Wrap(
        spacing: 4,
        children: badgeIds.map((id) {
          final info = BadgeEngine.getBadgeInfo(id);
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(color: Color(info.color).withOpacity(0.15), borderRadius: BorderRadius.circular(6)),
            child: Text('${info.icon} ${info.name.toUpperCase()}', style: TextStyle(color: Color(info.color), fontSize: 7, fontWeight: FontWeight.bold)),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildBottomAction(GameSession session, {bool isLandscape = false}) {
    final isCompleted = session.status == SessionStatus.completed;
    return Container(
      padding: EdgeInsets.all(isLandscape ? 0 : 24),
      decoration: isLandscape ? null : BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, TogoColors.surface])),
      child: GestureDetector(
        onTap: isCompleted ? () => _shareResult(session) : () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PointEntryScreen())),
        child: Container(
          height: 64,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: isCompleted ? [TogoColors.yellow, Color(0xFFFFA000)] : [TogoColors.red, Color(0xFFFF5252)]),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: (isCompleted ? TogoColors.yellow : TogoColors.red).withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 8))],
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(isCompleted ? Icons.share_rounded : Icons.add_rounded, color: isCompleted ? Colors.black : Colors.white),
                const SizedBox(width: 8),
                Flexible(child: Text(isCompleted ? 'PARTAGER' : 'SCORES', style: TextStyle(color: isCompleted ? Colors.black : Colors.white, fontWeight: FontWeight.w900, letterSpacing: 1.2, fontSize: 14))),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getTogoColor(int index) {
    const colors = [TogoColors.green, TogoColors.yellow, TogoColors.red];
    return colors[index % colors.length];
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
