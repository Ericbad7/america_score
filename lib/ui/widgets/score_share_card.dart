import 'package:flutter/material.dart';
import '../../models/game_session.dart';
import '../../models/player.dart';
import '../theme/togo_styles.dart';
import '../../services/badge_engine.dart';

class ScoreShareCard extends StatelessWidget {
  final GameSession session;
  final Player winner;

  const ScoreShareCard({
    super.key,
    required this.session,
    required this.winner,
  });

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: const MediaQueryData(size: Size(360, 640), devicePixelRatio: 3.0),
      child: Material(
        color: TogoColors.surface,
        child: Container(
          width: 360,
          height: 640,
          decoration: const BoxDecoration(
            color: TogoColors.surface,
            image: DecorationImage(
              image: AssetImage('assets/images/logo.png'),
              opacity: 0.03,
              scale: 2,
              alignment: Alignment.center,
            ),
          ),
          child: Stack(
            children: [
              Positioned(top: -50, right: -50, child: _GlowCircle(color: TogoColors.green.withOpacity(0.2), size: 200)),
              Positioned(bottom: -50, left: -50, child: _GlowCircle(color: TogoColors.red.withOpacity(0.2), size: 200)),
              
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 40.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Répartition automatique stable
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _buildAppBranding(),
                    _buildWinnerSection(),
                    _buildMatchStats(),
                    _buildLosersSection(),
                    _buildFooter(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBranding() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'AMERICA SCORE',
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: 4),
        ),
        Container(
          height: 2,
          width: 40,
          margin: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [TogoColors.green, TogoColors.yellow, TogoColors.red]),
            borderRadius: BorderRadius.circular(1),
          ),
        ),
        const Text(
          'TOGO PREMIUM EDITION',
          style: TextStyle(color: TogoColors.yellow, fontSize: 8, fontWeight: FontWeight.bold, letterSpacing: 2),
        ),
      ],
    );
  }

  Widget _buildWinnerSection() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'CHAMPION DE LOMÉ',
          style: TextStyle(color: TogoColors.yellow, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 3),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: TogoColors.yellow, width: 2),
            boxShadow: [BoxShadow(color: TogoColors.yellow.withOpacity(0.2), blurRadius: 20)],
          ),
          child: CircleAvatar(
            radius: 50,
            backgroundColor: TogoColors.green.withOpacity(0.2),
            child: Text(
              winner.name[0].toUpperCase(),
              style: const TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.w900),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          winner.name.toUpperCase(),
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900, letterSpacing: -1),
        ),
        if (winner.currentBadges.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Wrap(
              spacing: 8,
              children: winner.currentBadges.map((id) {
                final info = BadgeEngine.getBadgeInfo(id);
                return Text(info.icon, style: const TextStyle(fontSize: 20));
              }).toList(),
            ),
          ),
      ],
    );
  }

  Widget _buildMatchStats() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      decoration: TogoStyles.glassDecoration(opacity: 0.05, radius: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('SCORE FINAL', '${winner.score}'),
          _buildStatItem('ROUNDS', '${session.history.length}'),
          _buildStatItem('JOUEURS', '${session.players.length}'),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
        Text(label, style: const TextStyle(color: Colors.white24, fontSize: 7, fontWeight: FontWeight.bold, letterSpacing: 1)),
      ],
    );
  }

  Widget _buildLosersSection() {
    final losers = session.players.where((p) => p.uuid != winner.uuid).toList();
    losers.sort((a, b) => a.score.compareTo(b.score));

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'CLASSEMENT FINAL',
          style: TextStyle(color: Colors.white24, fontSize: 8, fontWeight: FontWeight.w900, letterSpacing: 2),
        ),
        const SizedBox(height: 12),
        ...losers.take(3).map((p) => Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                p.name.toUpperCase(),
                style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 8),
              Text(
                '${p.score} PTS',
                style: const TextStyle(color: Colors.white24, fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        )),
      ],
    );
  }

  Widget _buildFooter() {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'GÉNÉRÉ PAR AMERICA SCORE',
          style: TextStyle(color: Colors.white10, fontSize: 7, fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
        SizedBox(height: 4),
        Text(
          '🇹🇬 DISPONIBLE SUR ANDROID & IOS',
          style: TextStyle(color: Colors.white10, fontSize: 6, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class _GlowCircle extends StatelessWidget {
  final Color color;
  final double size;
  const _GlowCircle({required this.color, required this.size});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: color, blurRadius: size / 2, spreadRadius: 0)],
      ),
    );
  }
}
