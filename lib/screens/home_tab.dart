import 'package:flutter/material.dart';
import '../widgets/kural_card.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Hello, User',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.self_improvement, color: Color(0xFFD4AF37)),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 8,
              children: [
                Chip(label: Text('All'), backgroundColor: Color(0xFFCDDC39)),
                Chip(label: Text('Virtue')),
                Chip(label: Text('Wealth')),
                Chip(label: Text('Love')),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  KuralCard(title: 'அறத்துப்பால்', subtitle: 'Virtue', color: Color(0xFFCDDC39)),
                  KuralCard(title: 'பொருட்பால்', subtitle: 'Wealth', color: Color(0xFFFF6B6B)),
                  KuralCard(title: 'காமத்துப்பால்', subtitle: 'Love', color: Color(0xFF9B59B6)),
                  KuralCard(title: 'இன்றைய குறள்', subtitle: 'Today', color: Color(0xFFCDDC39)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
