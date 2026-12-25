import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../models/game_session.dart';
import '../../providers/game_provider.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(gameSessionProvider);
    if (session == null) return const Scaffold();

    final rounds = session.history.reversed.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Game History'),
        backgroundColor: Colors.grey[900],
      ),
      body: Container(
        color: Colors.black,
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: rounds.length,
          itemBuilder: (context, index) {
            final round = rounds[index];
            final winner = session.players.firstWhere((p) => p.uuid == round.winnerUuid);
            
            return Card(
              color: Colors.grey[900],
              margin: const EdgeInsets.only(bottom: 16),
              child: ExpansionTile(
                title: Text('Round ${round.roundNumber}', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFFD100))),
                subtitle: Text('Winner: ${winner.name} • ${DateFormat('HH:mm').format(round.timestamp)}'),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        ...round.loserPoints.map((lp) {
                          final player = session.players.firstWhere((p) => p.uuid == lp.playerUuid);
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(player.name),
                                Text('+${lp.points}', style: const TextStyle(color: Colors.red)),
                              ],
                            ),
                          );
                        }),
                        if (round.bonusRecipientUuids.isNotEmpty) ...[
                          const Divider(),
                          ...round.bonusRecipientUuids.map((uuid) {
                            final player = session.players.firstWhere((p) => p.uuid == uuid);
                            return Text('Bonus: ${player.name} (-10 pts)', style: const TextStyle(color: Color(0xFF006D3E)));
                          }),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
