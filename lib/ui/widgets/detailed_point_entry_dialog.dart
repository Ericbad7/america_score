import 'package:flutter/material.dart';
import '../../models/game_rule.dart';

class DetailedPointEntryDialog extends StatefulWidget {
  final GameRule rules;
  final String playerName;

  const DetailedPointEntryDialog({
    super.key,
    required this.rules,
    required this.playerName,
  });

  @override
  State<DetailedPointEntryDialog> createState() => _DetailedPointEntryDialogState();
}

class _DetailedPointEntryDialogState extends State<DetailedPointEntryDialog> {
  final Map<String, int> _selectedCards = {};

  int get _totalPoints {
    int total = 0;
    _selectedCards.forEach((key, count) {
      total += _getCardValue(key) * count;
    });
    return total;
  }

  int _getCardValue(String card) {
    switch (card) {
      case 'Ace': return widget.rules.aceValue;
      case 'Ace ♠': return widget.rules.aceSpadesValue;
      case '2': return widget.rules.card2Value;
      case '2 ♠': return widget.rules.card2SpadesValue;
      case '3': return widget.rules.card3Value;
      case '4': return widget.rules.card4Value;
      case '5': return widget.rules.card5Value;
      case '6': return widget.rules.card6Value;
      case '7': return widget.rules.card7Value;
      case '8': return widget.rules.card8Value;
      case '9': return widget.rules.card9Value;
      case '10': return widget.rules.card10Value;
      case 'Jack': return widget.rules.jackValue;
      case 'Jack ♠': return widget.rules.jackSpadesValue;
      case 'Queen': return widget.rules.queenValue;
      case 'King': return widget.rules.kingValue;
      case 'Joker': return widget.rules.jokerValue;
      default: return 0;
    }
  }

  void _updateCardCount(String card, int delta) {
    setState(() {
      final current = _selectedCards[card] ?? 0;
      final newValue = current + delta;
      if (newValue <= 0) {
        _selectedCards.remove(card);
      } else {
        _selectedCards[card] = newValue;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final cards = [
      'Ace', 'Ace ♠', '2', '2 ♠', '3', '4', '5', '6', '7', '8', '9', '10', 
      'Jack', 'Jack ♠', 'Queen', 'King',
      if (widget.rules.jokerEnabled) 'Joker'
    ];

    return AlertDialog(
      backgroundColor: Colors.grey[900],
      title: Text('Cards for ${widget.playerName}', style: const TextStyle(color: Colors.white)),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 0.8,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: cards.length,
                itemBuilder: (context, index) {
                  final card = cards[index];
                  final count = _selectedCards[card] ?? 0;
                  return _buildCardItem(card, count);
                },
              ),
            ),
            const Divider(color: Colors.grey),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('TOTAL:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey)),
                  Text('$_totalPoints', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFFFFD100))),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            setState(() {
              _selectedCards.clear();
            });
          },
          child: const Text('RESET', style: TextStyle(color: Colors.red)),
        ),
        const Spacer(),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('CANCEL'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(context).pop(_totalPoints),
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF006D3E)),
          child: const Text('CONFIRM'),
        ),
      ],
    );
  }

  Widget _buildCardItem(String card, int count) {
    return InkWell(
      onTap: () => _updateCardCount(card, 1),
      onLongPress: () => _updateCardCount(card, -1),
      child: Container(
        decoration: BoxDecoration(
          color: count > 0 ? const Color(0xFF006D3E).withOpacity(0.3) : Colors.grey[850],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: count > 0 ? const Color(0xFF006D3E) : Colors.transparent),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(card, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                Text('${_getCardValue(card)} pts', style: const TextStyle(fontSize: 10, color: Colors.grey)),
              ],
            ),
            if (count > 0)
              Positioned(
                top: 4,
                right: 4,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(color: Color(0xFFFFD100), shape: BoxShape.circle),
                  child: Text('$count', style: const TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
