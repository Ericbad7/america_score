import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/game_session.dart';
import '../../providers/game_provider.dart';
import '../widgets/detailed_point_entry_dialog.dart';
import '../theme/togo_styles.dart';

class PointEntryScreen extends ConsumerStatefulWidget {
  const PointEntryScreen({super.key});

  @override
  ConsumerState<PointEntryScreen> createState() => _PointEntryScreenState();
}

class _PointEntryScreenState extends ConsumerState<PointEntryScreen> {
  String? _winnerUuid;
  final Map<String, TextEditingController> _controllers = {};

  void _triggerHaptic() {
    final settings = ref.read(settingsProvider);
    if (settings?.hapticsEnabled ?? true) {
      HapticFeedback.lightImpact();
    }
  }

  void _triggerStrongHaptic() {
    final settings = ref.read(settingsProvider);
    if (settings?.hapticsEnabled ?? true) {
      HapticFeedback.mediumImpact();
    }
  }

  Future<void> _showDetailedEntry(dynamic player, dynamic rules) async {
    _triggerHaptic();
    final result = await showDialog<int>(
      context: context,
      builder: (context) => DetailedPointEntryDialog(
        rules: rules,
        playerName: player.name,
      ),
    );

    if (result != null) {
      setState(() {
        _controllers[player.uuid]!.text = result.toString();
      });
      _triggerStrongHaptic();
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _submitRound() {
    if (_winnerUuid == null) return;
    _triggerStrongHaptic();

    final session = ref.read(gameSessionProvider);
    if (session == null) return;

    final loserPointsMap = <String, int>{};
    for (var entry in _controllers.entries) {
      if (entry.key != _winnerUuid) {
        loserPointsMap[entry.key] = int.tryParse(entry.value.text) ?? 0;
      }
    }

    ref.read(gameSessionProvider.notifier).addRound(
          winnerUuid: _winnerUuid!,
          loserPointsMap: loserPointsMap,
        );

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(gameSessionProvider);
    if (session == null) return const Scaffold(backgroundColor: TogoColors.surface);

    final activePlayers = session.players.where((p) => !p.isEliminated).toList();
    final rules = session.rule.value!;

    return Scaffold(
      backgroundColor: TogoColors.surface,
      body: Stack(
        children: [
          Positioned(top: -50, left: -50, child: _GlowCircle(color: TogoColors.red.withOpacity(0.1), size: 300)),
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(context),
                Expanded(
                  child: OrientationBuilder(
                    builder: (context, orientation) {
                      if (orientation == Orientation.portrait) {
                        return _buildPortraitLayout(activePlayers, rules);
                      } else {
                        return _buildLandscapeLayout(activePlayers, rules);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
          _buildBottomAction(),
        ],
      ),
    );
  }

  Widget _buildPortraitLayout(List<dynamic> activePlayers, dynamic rules) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('SAISIE DES', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900, letterSpacing: -1)),
          const Text('SCORES DU ROUND', style: TextStyle(color: TogoColors.red, fontSize: 32, fontWeight: FontWeight.w900, height: 0.8)),
          const SizedBox(height: 40),
          _buildSectionTitle('QUI A GAGNÉ ?'),
          const SizedBox(height: 16),
          _buildWinnerSelector(activePlayers),
          if (_winnerUuid != null) ...[
            const SizedBox(height: 40),
            _buildSectionTitle('POINTS DES PERDANTS'),
            const SizedBox(height: 16),
            ...activePlayers.where((p) => p.uuid != _winnerUuid).map((p) => _buildPlayerPointCard(p, rules)),
          ],
          const SizedBox(height: 120),
        ],
      ),
    );
  }

  Widget _buildLandscapeLayout(List<dynamic> activePlayers, dynamic rules) {
    return Row(
      children: [
        Expanded(
          flex: 4,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('QUI A GAGNÉ ?', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
                const SizedBox(height: 24),
                _buildWinnerSelector(activePlayers),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
        VerticalDivider(color: Colors.white.withOpacity(0.05), width: 1),
        Expanded(
          flex: 6,
          child: _winnerUuid == null 
            ? const Center(child: Text('SÉLECTIONNEZ UN GAGNANT À GAUCHE', style: TextStyle(color: Colors.white10, fontWeight: FontWeight.bold)))
            : ListView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                children: [
                  const SizedBox(height: 8),
                  _buildSectionTitle('POINTS DES PERDANTS'),
                  const SizedBox(height: 16),
                  ...activePlayers.where((p) => p.uuid != _winnerUuid).map((p) => _buildPlayerPointCard(p, rules)),
                  const SizedBox(height: 120),
                ],
              ),
        ),
      ],
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.close_rounded, color: Colors.white70),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: const TextStyle(color: Colors.white24, fontWeight: FontWeight.w900, fontSize: 11, letterSpacing: 2));
  }

  Widget _buildWinnerSelector(List<dynamic> players) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: players.map((p) {
        final isSelected = _winnerUuid == p.uuid;
        return GestureDetector(
          onTap: () {
            _triggerHaptic();
            setState(() => _winnerUuid = p.uuid);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: TogoStyles.glassDecoration(
              glowColor: isSelected ? TogoColors.green : null,
              opacity: isSelected ? 0.2 : 0.05,
              radius: 12,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isSelected) const Icon(Icons.check_circle, color: TogoColors.green, size: 16),
                if (isSelected) const SizedBox(width: 8),
                Text(
                  p.name.toUpperCase(),
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.white38,
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPlayerPointCard(dynamic player, dynamic rules) {
    if (!_controllers.containsKey(player.uuid)) {
      _controllers[player.uuid!] = TextEditingController(text: '0');
    }

    final currentScore = player.score;
    final addedPoints = int.tryParse(_controllers[player.uuid]!.text) ?? 0;
    final projectedScore = currentScore + addedPoints;
    final isEliminated = rules.quota != null && projectedScore >= rules.quota;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: TogoStyles.glassDecoration(glowColor: isEliminated ? TogoColors.red : null),
      child: TogoStyles.glassEffect(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(player.name.toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16)),
                        Row(
                          children: [
                            Text('$currentScore', style: const TextStyle(color: Colors.white24, fontSize: 12)),
                            const Icon(Icons.arrow_right_alt, color: Colors.white10, size: 16),
                            Text('$projectedScore', style: TextStyle(color: isEliminated ? TogoColors.red : TogoColors.yellow, fontWeight: FontWeight.w900)),
                            if (isEliminated) const SizedBox(width: 8),
                            if (isEliminated) const Text('ÉLIMINÉ !', style: TextStyle(color: TogoColors.red, fontSize: 8, fontWeight: FontWeight.w900)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.grid_view_rounded, color: TogoColors.yellow, size: 20),
                    onPressed: () => _showDetailedEntry(player, rules),
                  ),
                ],
              ),
              const Divider(height: 32, color: Colors.white10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controllers[player.uuid],
                      onChanged: (val) => setState(() {}),
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 24),
                      decoration: const InputDecoration(border: InputBorder.none, hintText: '0'),
                    ),
                  ),
                  _buildQuickAdd(player.uuid!, '+1', 1),
                  const SizedBox(width: 8),
                  _buildQuickAdd(player.uuid!, '+5', 5),
                  const SizedBox(width: 8),
                  _buildQuickAdd(player.uuid!, '+10', 10),
                ],
              ),
              const SizedBox(height: 16),
              _buildMagicCardsRow(player, rules),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickAdd(String uuid, String label, int val) {
    return GestureDetector(
      onTap: () {
        _triggerHaptic();
        final current = int.tryParse(_controllers[uuid]!.text) ?? 0;
        setState(() => _controllers[uuid]!.text = (current + val).toString());
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: TogoStyles.glassDecoration(radius: 8, opacity: 0.1),
        child: Text(label, style: const TextStyle(color: TogoColors.yellow, fontWeight: FontWeight.w900, fontSize: 12)),
      ),
    );
  }

  Widget _buildMagicCardsRow(dynamic player, dynamic rules) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildMagicChip('AS', rules.aceValue, TogoColors.yellow, player.uuid!),
          _buildMagicChip('AS ♠', rules.aceSpadesValue, Colors.white, player.uuid!),
          _buildMagicChip('VALET', rules.jackValue, Colors.blue, player.uuid!),
          _buildMagicChip('8', rules.card8Value, TogoColors.red, player.uuid!),
          if (rules.jokerEnabled) _buildMagicChip('JOKER', rules.jokerValue, Colors.purple, player.uuid!),
        ],
      ),
    );
  }

  Widget _buildMagicChip(String label, int val, Color color, String uuid) {
    return GestureDetector(
      onTap: () {
        _triggerStrongHaptic();
        final current = int.tryParse(_controllers[uuid]!.text) ?? 0;
        setState(() => _controllers[uuid]!.text = (current + val).toString());
      },
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Text('$label +$val', style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.w900)),
      ),
    );
  }

  Widget _buildBottomAction() {
    final canSubmit = _winnerUuid != null;
    return Positioned(
      bottom: 0, left: 0, right: 0,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, TogoColors.surface]),
        ),
        child: GestureDetector(
          onTap: canSubmit ? _submitRound : null,
          child: Opacity(
            opacity: canSubmit ? 1 : 0.3,
            child: Container(
              height: 64,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [TogoColors.green, Color(0xFF00E676)]),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [if (canSubmit) BoxShadow(color: TogoColors.green.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 8))],
              ),
              child: const Center(
                child: Text('VALIDER LE ROUND', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 2)),
              ),
            ),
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
