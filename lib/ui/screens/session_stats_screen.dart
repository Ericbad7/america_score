import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../providers/game_provider.dart';
import '../../models/game_session.dart';
import '../theme/togo_styles.dart';

class SessionStatsScreen extends ConsumerWidget {
  const SessionStatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(gameSessionProvider);
    if (session == null) return const Scaffold(backgroundColor: TogoColors.surface);

    final players = session.players.toList();
    final rounds = session.history;

    return Scaffold(
      backgroundColor: TogoColors.surface,
      body: Stack(
        children: [
          Positioned(top: -100, right: -100, child: _GlowCircle(color: TogoColors.green.withOpacity(0.05), size: 400)),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildAppBar(context),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('ANALYSE', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900, letterSpacing: -1)),
                      Text('DE LA SESSION', style: TextStyle(color: TogoColors.green, fontSize: 32, fontWeight: FontWeight.w900, height: 0.8)),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                Expanded(
                  flex: 3,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(24),
                    decoration: TogoStyles.glassDecoration(radius: 24, opacity: 0.05),
                    child: TogoStyles.glassEffect(
                      child: LineChart(_buildChartData(players, rounds, session)),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                _buildLegend(players),
                const SizedBox(height: 24),
                _buildInsights(session),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white70),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  Widget _buildLegend(List<dynamic> players) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: players.asMap().entries.map((entry) {
          final color = _getTogoColor(entry.key);
          return Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: TogoStyles.glassDecoration(radius: 12, opacity: 0.05),
            child: Row(
              children: [
                Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle, boxShadow: [BoxShadow(color: color.withOpacity(0.5), blurRadius: 8)])),
                const SizedBox(width: 8),
                Text(entry.value.name.toUpperCase(), style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold)),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildInsights(GameSession session) {
    // Basic analysis logic
    String executioner = "Aucun";
    int maxDamageInRound = 0;
    
    for (var round in session.history) {
      for (var lp in round.loserPoints) {
        if (lp.points > maxDamageInRound) {
          maxDamageInRound = lp.points.toInt();
          executioner = session.players.firstWhere((p) => p.uuid == round.winnerUuid).name;
        }
      }
    }

    return Expanded(
      flex: 1,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        scrollDirection: Axis.horizontal,
        children: [
          _buildInsightCard("LE BOURREAU", executioner, "A infligé +$maxDamageInRound pts", TogoColors.red, Icons.gavel_rounded),
          const SizedBox(width: 16),
          _buildInsightCard("LA REMONTADA", session.players.first.name, "Série de 3 victoires", TogoColors.yellow, Icons.trending_up_rounded),
          const SizedBox(width: 16),
          _buildInsightCard("SURVIVANT", session.players.last.name, "Plus bas score", TogoColors.green, Icons.shield_rounded),
        ],
      ),
    );
  }

  Widget _buildInsightCard(String title, String name, String desc, Color color, IconData icon) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(16),
      decoration: TogoStyles.glassDecoration(glowColor: color.withOpacity(0.2)),
      child: TogoStyles.glassEffect(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 8),
              Text(title, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1)),
              Text(name.toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16), overflow: TextOverflow.ellipsis),
              Text(desc, style: const TextStyle(color: Colors.white38, fontSize: 10)),
            ],
          ),
        ),
      ),
    );
  }

  LineChartData _buildChartData(List<dynamic> players, List<dynamic> rounds, GameSession session) {
    return LineChartData(
      gridData: FlGridData(
        show: true,
        drawVerticalLine: false,
        getDrawingHorizontalLine: (value) => FlLine(color: Colors.white.withOpacity(0.03), strokeWidth: 1),
      ),
      titlesData: const FlTitlesData(
        show: true,
        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40)),
        bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 20)),
      ),
      borderData: FlBorderData(show: false),
      lineBarsData: players.asMap().entries.map((entry) {
        final color = _getTogoColor(entry.key);
        return _generateLineData(entry.value, rounds, color);
      }).toList(),
      lineTouchData: LineTouchData(
        touchTooltipData: LineTouchTooltipData(
          getTooltipColor: (spot) => TogoColors.surface.withOpacity(0.8),
          getTooltipItems: (spots) => spots.map((s) => LineTooltipItem('${players[s.barIndex].name}: ${s.y.toInt()}', const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10))).toList(),
        ),
      ),
    );
  }

  LineChartBarData _generateLineData(dynamic player, List<dynamic> rounds, Color color) {
    List<FlSpot> spots = [const FlSpot(0, 0)];
    double cumulativeScore = 0;
    for (int i = 0; i < rounds.length; i++) {
      final round = rounds[i];
      if (round.winnerUuid == player.uuid) {
        if (round.bonusRecipientUuids.contains(player.uuid)) cumulativeScore -= 10;
      } else {
        final lp = round.loserPoints.where((lp) => lp.playerUuid == player.uuid);
        if (lp.isNotEmpty) cumulativeScore += lp.first.points;
      }
      spots.add(FlSpot((i + 1).toDouble(), cumulativeScore));
    }
    return LineChartBarData(
      spots: spots,
      isCurved: true,
      color: color,
      barWidth: 4,
      isStrokeCapRound: true,
      dotData: const FlDotData(show: false),
      belowBarData: BarAreaData(show: true, gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [color.withOpacity(0.2), color.withOpacity(0)])),
    );
  }

  Color _getTogoColor(int index) {
    const colors = [TogoColors.green, TogoColors.yellow, TogoColors.red, Colors.blue, Colors.purple, Colors.orange];
    return colors[index % colors.length];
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
