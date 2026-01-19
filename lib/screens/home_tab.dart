import 'package:flutter/material.dart';
import '../widgets/kural_card.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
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
                  backgroundColor: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                  child: Icon(
                    Icons.self_improvement,
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 8,
              children: [
                Chip(
                  label: const Text('All'),
                  backgroundColor: const Color(0xFF2F4F4F),
                  labelStyle: const TextStyle(color: Colors.white),
                ),
                Chip(
                  label: const Text('Virtue'),
                  backgroundColor: isDark ? const Color(0xFF2A2A2A) : const Color(0xFFF0F0F0),
                ),
                Chip(
                  label: const Text('Wealth'),
                  backgroundColor: isDark ? const Color(0xFF2A2A2A) : const Color(0xFFF0F0F0),
                ),
                Chip(
                  label: const Text('Love'),
                  backgroundColor: isDark ? const Color(0xFF2A2A2A) : const Color(0xFFF0F0F0),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  KuralCard(
                    title: 'அறத்துப்பால்',
                    subtitle: 'Virtue',
                    color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                  ),
                  KuralCard(
                    title: 'பொருட்பால்',
                    subtitle: 'Wealth',
                    color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                  ),
                  KuralCard(
                    title: 'காமத்துப்பால்',
                    subtitle: 'Love',
                    color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                  ),
                  KuralCard(
                    title: 'இன்றைய குறள்',
                    subtitle: 'Today',
                    color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
