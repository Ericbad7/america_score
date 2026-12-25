import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/game_rule.dart';
import '../../providers/game_provider.dart';
import '../theme/togo_styles.dart';
import 'game_board_screen.dart';
import 'statistics_screen.dart';

class GameSetupScreen extends ConsumerStatefulWidget {
  const GameSetupScreen({super.key});

  @override
  ConsumerState<GameSetupScreen> createState() => _GameSetupScreenState();
}

class _GameSetupScreenState extends ConsumerState<GameSetupScreen> {
  final List<TextEditingController> _playerControllers = [
    TextEditingController(text: 'Joueur 1'),
    TextEditingController(text: 'Joueur 2'),
  ];
  late GameRule _selectedRule;

  @override
  void initState() {
    super.initState();
    final settings = ref.read(settingsProvider);
    _selectedRule = settings?.toGameRule() ?? GameRule.standard();
  }

  @override
  void dispose() {
    for (var controller in _playerControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _addPlayer() {
    setState(() {
      _playerControllers.add(TextEditingController(text: 'Joueur ${_playerControllers.length + 1}'));
    });
  }

  void _removePlayer(int index) {
    if (_playerControllers.length > 2) {
      setState(() {
        _playerControllers[index].dispose();
        _playerControllers.removeAt(index);
      });
    }
  }

  Future<void> _startGame() async {
    final names = _playerControllers
        .map((c) => c.text.trim())
        .where((name) => name.isNotEmpty)
        .toList();

    if (names.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Il faut au moins 2 joueurs')));
      return;
    }

    await ref.read(gameSessionProvider.notifier).startNewGame(
          playerNames: names,
          rules: _selectedRule,
        );

    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const GameBoardScreen()),
      );
    }
  }

  Future<void> _saveAsProfile() async {
    final nameController = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: TogoColors.surface,
        title: const Text('NOM DU PROFIL', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 14)),
        content: TextField(
          controller: nameController,
          autofocus: true,
          style: const TextStyle(color: Colors.white),
          decoration: TogoStyles.inputDecoration('ex: Match Rapide'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('ANNULER', style: TextStyle(color: Colors.grey))),
          TextButton(
            onPressed: () => Navigator.pop(context, nameController.text.trim()),
            child: const Text('SAUVEGARDER', style: TextStyle(color: TogoColors.yellow, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );

    if (name != null && name.isNotEmpty) {
      final newProfile = GameRule()
        ..name = name
        ..isProfile = true
        ..mode = _selectedRule.mode
        ..quota = _selectedRule.quota
        ..bonusEnabled = _selectedRule.bonusEnabled
        ..bonusValue = _selectedRule.bonusValue
        ..consecutiveWinsThreshold = _selectedRule.consecutiveWinsThreshold
        ..aceValue = _selectedRule.aceValue
        ..card8Value = _selectedRule.card8Value
        ..jokerValue = _selectedRule.jokerValue
        ..jokerEnabled = _selectedRule.jokerEnabled;

      await ref.read(isarServiceProvider).saveRule(newProfile);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Profil "$name" sauvegardé')));
    }
  }

  Future<void> _loadProfile() async {
    final profiles = await ref.read(isarServiceProvider).getProfiles();
    if (profiles.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Aucun profil sauvegardé')));
      return;
    }

    final selected = await showDialog<GameRule>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: TogoColors.surface,
        title: const Text('CHARGER UN PROFIL', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 14)),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: profiles.length,
            itemBuilder: (context, index) {
              final p = profiles[index];
              return ListTile(
                title: Text(p.name.toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                subtitle: Text('${p.quota ?? "∞"} PTS • ${p.mode == GameMode.pointsCumul ? "POINTS" : "MANCHES"}', style: const TextStyle(color: Colors.white24, fontSize: 10)),
                onTap: () => Navigator.pop(context, p),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, color: TogoColors.red, size: 20),
                  onPressed: () async {
                    await ref.read(isarServiceProvider).deleteProfile(p.id);
                    Navigator.pop(context);
                    _loadProfile();
                  },
                ),
              );
            },
          ),
        ),
      ),
    );

    if (selected != null) {
      setState(() => _selectedRule = selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TogoColors.surface,
      body: Stack(
        children: [
          Positioned(top: -50, left: -50, child: _GlowCircle(color: TogoColors.green.withOpacity(0.1), size: 300)),
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(context),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 24),
                        const Text('CONFIGURATION', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900, letterSpacing: -1)),
                        const Text('DE LA PARTIE', style: TextStyle(color: TogoColors.yellow, fontSize: 32, fontWeight: FontWeight.w900, height: 0.8)),
                        const SizedBox(height: 40),
                        
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildSectionTitle('LES JOUEURS'),
                            Text('${_playerControllers.length} JOUEURS', style: const TextStyle(color: Colors.white10, fontSize: 10, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        ...List.generate(_playerControllers.length, (i) => _buildPlayerField(i)),
                        _buildAddPlayerButton(),
                        
                        const SizedBox(height: 40),
                        _buildSectionTitle('RÈGLES ET PROFILS'),
                        const SizedBox(height: 16),
                        _buildRuleCard(),
                        const SizedBox(height: 120),
                      ],
                    ),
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

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white70),
          ),
          const Spacer(),
          _buildGlassIconButton(Icons.folder_open_rounded, _loadProfile),
          const SizedBox(width: 12),
          _buildGlassIconButton(Icons.save_rounded, _saveAsProfile),
        ],
      ),
    );
  }

  Widget _buildGlassIconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: TogoStyles.glassDecoration(radius: 12),
        child: Icon(icon, color: TogoColors.yellow, size: 20),
      ),
    );
  }

  Widget _buildPlayerField(int index) {
    final color = _getTogoColor(index);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: TogoStyles.glassDecoration(glowColor: color.withOpacity(0.3), radius: 16),
      child: TogoStyles.glassEffect(
        radius: 16,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            children: [
              Container(
                width: 32, height: 32,
                decoration: BoxDecoration(color: color.withOpacity(0.2), shape: BoxShape.circle, border: Border.all(color: color.withOpacity(0.5))),
                child: Center(child: Text('${index + 1}', style: TextStyle(color: color, fontWeight: FontWeight.bold))),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextField(
                  controller: _playerControllers[index],
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  decoration: const InputDecoration(border: InputBorder.none, hintText: 'Nom...'),
                ),
              ),
              if (_playerControllers.length > 2)
                IconButton(
                  onPressed: () => _removePlayer(index),
                  icon: const Icon(Icons.close, color: Colors.white24, size: 18),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAddPlayerButton() {
    return GestureDetector(
      onTap: _addPlayer,
      child: Container(
        margin: const EdgeInsets.only(top: 8),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: TogoStyles.glassDecoration(radius: 16, opacity: 0.03),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_circle_outline, color: TogoColors.yellow, size: 20),
            const SizedBox(width: 12),
            Text('AJOUTER UN JOUEUR', style: TextStyle(color: TogoColors.yellow, fontWeight: FontWeight.bold, letterSpacing: 1.2, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildRuleCard() {
    return Container(
      decoration: TogoStyles.glassDecoration(glowColor: TogoColors.green),
      child: TogoStyles.glassEffect(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: TogoColors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.settings_suggest_rounded, color: TogoColors.green),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_selectedRule.name.toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 14)),
                        Text('${_selectedRule.quota ?? "ILLIMITÉ"} PTS • ${_selectedRule.mode == GameMode.pointsCumul ? 'POINTS' : 'MANCHES'}', 
                             style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  _buildGlassIconButton(Icons.edit_rounded, _showRuleEditor),
                ],
              ),
              const Padding(padding: EdgeInsets.symmetric(vertical: 20), child: Divider(color: Colors.white10)),
              _buildRuleToggle('Bonus de série (${_selectedRule.bonusValue} pts)', _selectedRule.bonusEnabled, (v) => setState(() => _selectedRule.bonusEnabled = v)),
              const SizedBox(height: 12),
              _buildRuleToggle('Assistant Vocal', _selectedRule.voiceEnabled, (v) => setState(() => _selectedRule.voiceEnabled = v)),
            ],
          ),
        ),
      ),
    );
  }

  void _showRuleEditor() async {
    // Une interface simplifiée pour modifier Quota et Mode pour CE match
    await showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: TogoColors.surface,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: const Text('MODIFIER LES RÈGLES', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('Mode de jeu', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                trailing: DropdownButton<GameMode>(
                  value: _selectedRule.mode,
                  dropdownColor: TogoColors.surface,
                  items: GameMode.values.map((m) => DropdownMenuItem(value: m, child: Text(m == GameMode.pointsCumul ? "POINTS" : "MANCHES", style: const TextStyle(color: TogoColors.yellow, fontSize: 12)))).toList(),
                  onChanged: (v) => setDialogState(() => _selectedRule.mode = v!),
                ),
              ),
              const Divider(color: Colors.white10),
              _buildDialogEditItem('Quota', _selectedRule.quota ?? 100, (v) => setDialogState(() => _selectedRule.quota = v)),
              _buildDialogEditItem('Bonus', _selectedRule.bonusValue, (v) => setDialogState(() => _selectedRule.bonusValue = v)),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('VALIDER', style: TextStyle(color: TogoColors.green, fontWeight: FontWeight.bold))),
          ],
        ),
      ),
    );
    setState(() {});
  }

  Widget _buildDialogEditItem(String label, int value, Function(int) onUpdate) {
    return ListTile(
      title: Text(label, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(icon: const Icon(Icons.remove_circle_outline, color: TogoColors.red, size: 20), onPressed: () => onUpdate(value - 1)),
          Text('$value', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
          IconButton(icon: const Icon(Icons.add_circle_outline, color: TogoColors.green, size: 20), onPressed: () => onUpdate(value + 1)),
        ],
      ),
    );
  }

  Widget _buildRuleToggle(String label, bool value, Function(bool) onChanged) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, fontSize: 13)),
        Switch.adaptive(value: value, onChanged: onChanged, activeColor: TogoColors.green),
      ],
    );
  }

  Widget _buildBottomAction() {
    return Positioned(
      bottom: 0, left: 0, right: 0,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, TogoColors.surface.withOpacity(0.9)])),
        child: GestureDetector(
          onTap: _startGame,
          child: Container(
            height: 64,
            decoration: BoxDecoration(gradient: const LinearGradient(colors: [TogoColors.red, Color(0xFFFF5252)]), borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: TogoColors.red.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 8))]),
            child: const Center(child: Text('LANCER LE MATCH', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 2))),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: const TextStyle(color: Colors.white24, fontWeight: FontWeight.w900, fontSize: 11, letterSpacing: 2));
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
