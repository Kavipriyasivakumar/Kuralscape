import 'package:flutter/material.dart';
import '../models/kural.dart';
import '../models/reel.dart';

class ReelCreatorScreen extends StatefulWidget {
  const ReelCreatorScreen({super.key});

  @override
  State<ReelCreatorScreen> createState() => _ReelCreatorScreenState();
}

class _ReelCreatorScreenState extends State<ReelCreatorScreen> {
  Kural? selectedKural;
  String selectedTheme = 'Motivation Monday';
  String selectedMusicStyle = 'Lofi';
  String selectedAnimation = 'Fade In';
  bool includeVoiceOver = true;
  bool includeSubtitles = true;

  final List<String> themes = [
    'Motivation Monday',
    'Love Friday',
    'Wisdom Wednesday',
    'Thoughtful Thursday',
    'Spiritual Sunday',
  ];

  final List<String> musicStyles = [
    'Lofi',
    'Classical',
    'Ambient',
    'Traditional',
    'Modern',
  ];

  final List<String> animations = [
    'Fade In',
    'Slide Up',
    'Zoom In',
    'Typewriter',
    'Glow Effect',
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF1A1A1A) : const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: isDark ? const Color(0xFF1A1A1A) : const Color(0xFFF8F9FA),
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.arrow_back, size: 20),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Create Reel',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: selectedKural != null ? _createReel : null,
            child: Text(
              'Create',
              style: TextStyle(
                color: selectedKural != null
                    ? const Color(0xFF2F4F4F)
                    : Colors.grey,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Preview Card
            Container(
              width: double.infinity,
              height: 400,
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isDark ? const Color(0xFF3A3A3A) : const Color(0xFFF0F0F0),
                  width: 2,
                ),
              ),
              child: Stack(
                children: [
                  if (selectedKural != null)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: isDark ? const Color(0xFF3A3A3A) : const Color(0xFFF0F0F0),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    selectedKural!.tamil,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      height: 1.8,
                                    ),
                                  ),
                                  if (includeSubtitles) ...[
                                    const SizedBox(height: 16),
                                    Text(
                                      selectedKural!.transliteration,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontStyle: FontStyle.italic,
                                        color: Colors.white70,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF2F4F4F),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                selectedTheme,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.video_library,
                            size: 64,
                            color: Colors.white54,
                          ),
                          SizedBox(height: 16),
                          Text(
                            'Select a Kural to preview',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  // Duration indicator
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.timer, color: Colors.white, size: 16),
                          SizedBox(width: 4),
                          Text(
                            '15s',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Select Kural
            const Text(
              'Select Kural',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<Kural>(
              value: selectedKural,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                prefixIcon: const Icon(Icons.auto_stories, color: Color(0xFF2F4F4F)),
              ),
              hint: const Text('Choose a Kural'),
              items: KuralData.getSampleKurals().map((kural) {
                return DropdownMenuItem(
                  value: kural,
                  child: Text(
                    'Kural #${kural.number} - ${kural.chapter}',
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedKural = value;
                });
              },
            ),
            const SizedBox(height: 20),
            // Theme Selection
            const Text(
              'Choose Theme',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: themes.map((theme) {
                final isSelected = selectedTheme == theme;
                return GestureDetector(
                  onTap: () => setState(() => selectedTheme = theme),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF2F4F4F)
                          : (isDark ? const Color(0xFF2A2A2A) : Colors.grey[200]),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected
                            ? const Color(0xFF2F4F4F)
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Text(
                      theme,
                      style: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : (isDark ? Colors.white : Colors.black87),
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            // Music Style
            const Text(
              'Music Style',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: selectedMusicStyle,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                prefixIcon: const Icon(Icons.music_note, color: Color(0xFF2F4F4F)),
              ),
              items: musicStyles.map((style) {
                return DropdownMenuItem(
                  value: style,
                  child: Text(style),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedMusicStyle = value!;
                });
              },
            ),
            const SizedBox(height: 20),
            // Animation Style
            const Text(
              'Animation Style',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: selectedAnimation,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                prefixIcon: const Icon(Icons.animation, color: Color(0xFF2F4F4F)),
              ),
              items: animations.map((animation) {
                return DropdownMenuItem(
                  value: animation,
                  child: Text(animation),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedAnimation = value!;
                });
              },
            ),
            const SizedBox(height: 20),
            // Options
            const Text(
              'Options',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Tamil Voice-Over'),
                    subtitle: const Text('Add Tamil narration'),
                    value: includeVoiceOver,
                    activeColor: const Color(0xFF2F4F4F),
                    onChanged: (value) {
                      setState(() {
                        includeVoiceOver = value;
                      });
                    },
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Subtitles'),
                    subtitle: const Text('Show transliteration'),
                    value: includeSubtitles,
                    activeColor: const Color(0xFF2F4F4F),
                    onChanged: (value) {
                      setState(() {
                        includeSubtitles = value;
                      });
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Info Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF2A2A2A) : const Color(0xFFF0F0F0),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Your reel will be 15 seconds long and posted to your profile',
                      style: TextStyle(
                        fontSize: 14,
                        color: isDark ? Colors.white70 : Colors.black54,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _createReel() {
    if (selectedKural == null) return;

    // Show creating dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF2F4F4F)),
            ),
            const SizedBox(height: 16),
            const Text('Creating your reel...'),
            const SizedBox(height: 8),
            Text(
              'Adding $selectedAnimation animation',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );

    // Simulate reel creation
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context); // Close loading dialog
      
      // Show success dialog
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.check_circle, color: Color(0xFF2F4F4F), size: 32),
              SizedBox(width: 12),
              Text('Reel Created!'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Your reel has been created successfully!'),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF2F4F4F).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoRow('Kural', '#${selectedKural!.number}'),
                    _buildInfoRow('Theme', selectedTheme),
                    _buildInfoRow('Music', selectedMusicStyle),
                    _buildInfoRow('Animation', selectedAnimation),
                    _buildInfoRow('Duration', '15 seconds'),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close success dialog
                Navigator.pop(context); // Go back to reels
              },
              child: const Text(
                'View in Reels',
                style: TextStyle(color: Color(0xFF2F4F4F)),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Close success dialog
                setState(() {
                  // Reset form
                  selectedKural = null;
                  selectedTheme = 'Motivation Monday';
                  selectedMusicStyle = 'Lofi';
                  selectedAnimation = 'Fade In';
                  includeVoiceOver = true;
                  includeSubtitles = true;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2F4F4F),
                foregroundColor: Colors.white,
              ),
              child: const Text('Create Another'),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
