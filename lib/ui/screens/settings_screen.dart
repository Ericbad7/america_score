import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../theme/togo_styles.dart';
import '../../providers/game_provider.dart';
import '../../models/app_settings.dart';
import '../../models/game_rule.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    
    if (settings == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: TogoColors.surface,
      body: Stack(
        children: [
          Positioned(
            top: -100,
            right: -100,
            child: _GlowCircle(color: TogoColors.red.withOpacity(0.05), size: 400),
          ),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              children: [
                const SizedBox(height: 40),
                const Text('PARAMÈTRES', style: TogoStyles.titleStyle),
                const Text('L’APPLICATION', style: TogoStyles.titleStyle),
                const SizedBox(height: 40),
                
                _buildSectionTitle('PRÉFÉRENCES DE L’APP'),
                const SizedBox(height: 16),
                _buildSettingCard(
                  icon: Icons.volume_up_rounded,
                  title: 'Assistant Vocal',
                  subtitle: 'Annonce les scores et les alertes',
                  trailing: Switch.adaptive(
                    value: settings.voiceEnabled, 
                    onChanged: (v) {
                      settings.voiceEnabled = v;
                      ref.read(settingsProvider.notifier).updateSettings(settings);
                    },
                    activeColor: TogoColors.green,
                  ),
                ),
                const SizedBox(height: 12),
                _buildSettingCard(
                  icon: Icons.vibration_rounded,
                  title: 'Vibreur (Haptique)',
                  subtitle: 'Retour tactile lors de la saisie',
                  trailing: Switch.adaptive(
                    value: settings.hapticsEnabled, 
                    onChanged: (v) {
                      settings.hapticsEnabled = v;
                      ref.read(settingsProvider.notifier).updateSettings(settings);
                    },
                    activeColor: TogoColors.green,
                  ),
                ),
                
                const SizedBox(height: 40),
                _buildSectionTitle('RÈGLES PAR DÉFAUT'),
                const SizedBox(height: 16),
                _buildModeSelector(settings, ref),
                const SizedBox(height: 12),
                _buildSettingCard(
                  icon: Icons.flag_rounded,
                  title: 'Quota par défaut',
                  subtitle: 'Limite de points (${settings.defaultQuota ?? "Illimité"})',
                  onTap: () => _showIntEditDialog(context, ref, settings, 'Quota', settings.defaultQuota ?? 100, (v) => settings.defaultQuota = v, minValue: 1),
                ),
                const SizedBox(height: 12),
                _buildSettingCard(
                  icon: Icons.stars_rounded,
                  title: 'Bonus de série',
                  subtitle: 'Points octroyés (${settings.defaultBonusValue} pts)',
                  onTap: () => _showIntEditDialog(context, ref, settings, 'Valeur Bonus', settings.defaultBonusValue, (v) => settings.defaultBonusValue = v),
                ),

                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSectionTitle('VALEURS DES CARTES'),
                    TextButton(
                      onPressed: () => _resetToFactory(context, ref),
                      child: const Text('RÉINITIALISER', style: TextStyle(color: TogoColors.yellow, fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                _buildCardValuesGrid(context, ref, settings),

                const SizedBox(height: 40),
                _buildSectionTitle('MAINTENANCE'),
                const SizedBox(height: 16),
                _buildSettingCard(
                  icon: Icons.delete_forever_rounded,
                  title: 'Réinitialiser Stats',
                  subtitle: 'Effacer le classement global',
                  onTap: () => _confirmReset(context, ref),
                  color: TogoColors.red,
                ),

                const SizedBox(height: 40),
                _buildSectionTitle('À PROPOS'),
                const SizedBox(height: 16),
                _buildSettingCard(
                  icon: Icons.info_outline_rounded,
                  title: 'Version',
                  subtitle: '2.0.0 - Togo Premium Edition',
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _resetToFactory(BuildContext context, WidgetRef ref) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: TogoColors.surface,
        title: const Text('RÉINITIALISER LES CARTES ?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 14)),
        content: const Text('Toutes les valeurs de cartes reviendront aux standards (As=11, Figures=10, 8=50).', style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('ANNULER', style: TextStyle(color: Colors.grey))),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('RÉINITIALISER', style: TextStyle(color: TogoColors.yellow, fontWeight: FontWeight.bold))),
        ],
      ),
    );

    if (confirm == true) {
      final fresh = AppSettings(); // Nouveau avec valeurs par défaut codées
      await ref.read(settingsProvider.notifier).updateSettings(fresh);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Valeurs réinitialisées aux standards')));
      }
    }
  }

  Widget _buildModeSelector(AppSettings settings, WidgetRef ref) {
    return Container(
      decoration: TogoStyles.glassDecoration(opacity: 0.05),
      child: TogoStyles.glassEffect(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Icon(Icons.psychology_rounded, color: Colors.white70, size: 20),
              const SizedBox(width: 16),
              const Expanded(
                child: Text('Mode de jeu', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
              ),
              DropdownButton<GameMode>(
                value: settings.defaultMode,
                dropdownColor: TogoColors.surface,
                underline: const SizedBox(),
                items: GameMode.values.map((m) => DropdownMenuItem(
                  value: m, 
                  child: Text(m == GameMode.pointsCumul ? 'POINTS' : 'MANCHES', style: const TextStyle(color: TogoColors.yellow, fontSize: 12, fontWeight: FontWeight.bold))
                )).toList(),
                onChanged: (val) {
                  if (val != null) {
                    settings.defaultMode = val;
                    ref.read(settingsProvider.notifier).updateSettings(settings);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardValuesGrid(BuildContext context, WidgetRef ref, AppSettings settings) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: [
        _buildMiniCardEdit(context, ref, settings, 'AS', settings.aceValue, (v) => settings.aceValue = v),
        _buildMiniCardEdit(context, ref, settings, 'VALET', settings.jackValue, (v) => settings.jackValue = v),
        _buildMiniCardEdit(context, ref, settings, 'DAME', settings.queenValue, (v) => settings.queenValue = v),
        _buildMiniCardEdit(context, ref, settings, 'ROI', settings.kingValue, (v) => settings.kingValue = v),
        _buildMiniCardEdit(context, ref, settings, '8', settings.card8Value, (v) => settings.card8Value = v),
        _buildMiniCardEdit(context, ref, settings, 'JOKER', settings.jokerValue, (v) => settings.jokerValue = v),
      ],
    );
  }

  Widget _buildMiniCardEdit(BuildContext context, WidgetRef ref, AppSettings settings, String label, int value, Function(int) onUpdate) {
    return GestureDetector(
      onTap: () => _showIntEditDialog(context, ref, settings, label, value, onUpdate, minValue: 0),
      child: Container(
        decoration: TogoStyles.glassDecoration(opacity: 0.05),
        child: TogoStyles.glassEffect(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(label, style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.w900)),
                  Text('$value', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showIntEditDialog(BuildContext context, WidgetRef ref, AppSettings settings, String title, int current, Function(int) onUpdate, {int? minValue}) async {
    int val = current;
    final result = await showDialog<int>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: TogoColors.surface,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(title.toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
          ),
          content: Container(
            constraints: const BoxConstraints(maxWidth: 200),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.remove_circle_outline, color: (minValue != null && val <= minValue) ? Colors.white10 : TogoColors.red), 
                  onPressed: (minValue != null && val <= minValue) ? null : () => setDialogState(() => val--)
                ),
                Expanded(
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text('$val', style: const TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.w900)),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline, color: TogoColors.green), 
                  onPressed: () => setDialogState(() => val++)
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('ANNULER', style: TextStyle(color: Colors.grey))),
            TextButton(onPressed: () => Navigator.pop(context, val), child: const Text('VALIDER', style: TextStyle(color: TogoColors.yellow, fontWeight: FontWeight.bold))),
          ],
        ),
      ),
    );

    if (result != null) {
      onUpdate(result);
      ref.read(settingsProvider.notifier).updateSettings(settings);
    }
  }

  Future<void> _confirmReset(BuildContext context, WidgetRef ref) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: TogoColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: TogoColors.red, width: 0.5),
        ),
        title: const Text('TOUT EFFACER ?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
        content: const Text('Toutes les statistiques de victoires et records seront effacés définitivement.', style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('ANNULER', style: TextStyle(color: Colors.grey))),
          TextButton(
            onPressed: () => Navigator.pop(context, true), 
            child: const Text('TOUT EFFACER', style: TextStyle(color: TogoColors.red, fontWeight: FontWeight.bold))
          ),
        ],
      ),
    );

    if (confirm == true) {
      await ref.read(settingsProvider.notifier).resetStats();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Statistiques réinitialisées')));
      }
    }
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white24,
        fontWeight: FontWeight.w900,
        fontSize: 11,
        letterSpacing: 2,
      ),
    );
  }

  Widget _buildSettingCard({
    required IconData icon,
    required String title,
    required String subtitle,
    Widget? trailing,
    VoidCallback? onTap,
    Color? color,
  }) {
    return Container(
      decoration: TogoStyles.glassDecoration(opacity: 0.05, glowColor: color?.withOpacity(0.2)),
      child: TogoStyles.glassEffect(
        child: ListTile(
          onTap: onTap,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: (color ?? Colors.white).withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color ?? Colors.white70, size: 20),
          ),
          title: Text(
            title,
            style: TextStyle(color: color ?? Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
          ),
          subtitle: Text(
            subtitle,
            style: const TextStyle(color: Colors.white38, fontSize: 12),
          ),
          trailing: trailing ?? (onTap != null ? const Icon(Icons.chevron_right, color: Colors.white10) : null),
        ),
      ),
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
