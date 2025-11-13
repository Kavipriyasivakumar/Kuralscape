import 'package:flutter/material.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/kural.dart';
import '../screens/kural_detail_screen.dart';

class RandomKuralSheet extends StatefulWidget {
  final Kural kural;

  const RandomKuralSheet({super.key, required this.kural});

  @override
  State<RandomKuralSheet> createState() => _RandomKuralSheetState();
}

class _RandomKuralSheetState extends State<RandomKuralSheet> {
  final ScreenshotController _screenshotController = ScreenshotController();
  final FlutterTts _flutterTts = FlutterTts();
  late Kural currentKural;
  bool isPlayingTamil = false;
  bool isPlayingEnglish = false;

  @override
  void initState() {
    super.initState();
    currentKural = widget.kural;
    _initTts();
  }

  Future<void> _initTts() async {
    await _flutterTts.setVolume(1.0);
    await _flutterTts.setSpeechRate(0.4);
    await _flutterTts.setPitch(1.0);
    
    _flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          isPlayingTamil = false;
          isPlayingEnglish = false;
        });
      }
    });
  }

  Future<void> _speakTamil() async {
    if (isPlayingTamil) {
      await _flutterTts.stop();
      setState(() {
        isPlayingTamil = false;
      });
    } else {
      await _flutterTts.stop();
      await _flutterTts.setLanguage("ta-IN");
      setState(() {
        isPlayingTamil = true;
        isPlayingEnglish = false;
      });
      await _flutterTts.speak(currentKural.tamil);
    }
  }

  Future<void> _speakEnglish() async {
    if (isPlayingEnglish) {
      await _flutterTts.stop();
      setState(() {
        isPlayingEnglish = false;
      });
    } else {
      await _flutterTts.stop();
      await _flutterTts.setLanguage("en-US");
      setState(() {
        isPlayingEnglish = true;
        isPlayingTamil = false;
      });
      await _flutterTts.speak(currentKural.english);
    }
  }

  Future<void> _shareAsImage() async {
    try {
      final image = await _screenshotController.capture();
      if (image != null) {
        final directory = await getTemporaryDirectory();
        final imagePath = '${directory.path}/kural_${currentKural.number}.png';
        final imageFile = File(imagePath);
        await imageFile.writeAsBytes(image);
        
        await Share.shareXFiles(
          [XFile(imagePath)],
          text: 'Thirukural #${currentKural.number}',
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error sharing image: $e')),
        );
      }
    }
  }

  void _generateNewKural() {
    _flutterTts.stop();
    setState(() {
      currentKural = KuralData.getRandomKural();
      isPlayingTamil = false;
      isPlayingEnglish = false;
    });
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1A1A1A) : const Color(0xFFFFFBF0),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              // Handle bar
              Container(
                margin: const EdgeInsets.only(top: 12, bottom: 8),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[400],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      '🎲 Random Kural',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              // Content
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Screenshot(
                        controller: _screenshotController,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: isDark ? const Color(0xFF3A3A3A) : const Color(0xFFF0F0F0),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      'திருக்குறள் #${currentKural.number}',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: isDark ? Colors.white : Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    Text(
                                      currentKural.tamil,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        height: 1.8,
                                        color: isDark ? Colors.white : Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      currentKural.transliteration,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontStyle: FontStyle.italic,
                                        color: isDark ? Colors.white70 : Colors.black54,
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    Text(
                                      currentKural.english,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 16,
                                        height: 1.6,
                                        color: isDark ? Colors.white : Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      // Voice playback buttons
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: _speakTamil,
                              icon: Icon(
                                isPlayingTamil ? Icons.stop : Icons.volume_up,
                              ),
                              label: Text(isPlayingTamil ? 'Stop' : 'Tamil'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isPlayingTamil
                                    ? Colors.red
                                    : (isDark ? const Color(0xFF3A3A3A) : const Color(0xFF2F4F4F)),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: _speakEnglish,
                              icon: Icon(
                                isPlayingEnglish ? Icons.stop : Icons.volume_up,
                              ),
                              label: Text(isPlayingEnglish ? 'Stop' : 'English'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isPlayingEnglish
                                    ? Colors.red
                                    : (isDark ? const Color(0xFF3A3A3A) : const Color(0xFF2F4F4F)),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Action buttons
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: _generateNewKural,
                              icon: const Icon(Icons.shuffle_rounded),
                              label: const Text('New Random'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isDark ? const Color(0xFF3A3A3A) : const Color(0xFF2F4F4F),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: _shareAsImage,
                              icon: const Icon(Icons.image),
                              label: const Text('Save Image'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isDark ? const Color(0xFF3A3A3A) : const Color(0xFF2F4F4F),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => KuralDetailScreen(kural: currentKural),
                              ),
                            );
                          },
                          icon: const Icon(Icons.visibility),
                          label: const Text('View Full Details'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: isDark ? Colors.white70 : Colors.black54,
                            side: BorderSide(
                              color: isDark ? Colors.white30 : Colors.black26,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF3A3A3A) : const Color(0xFFF0F0F0),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.category,
                              color: isDark ? Colors.white70 : Colors.black54,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${currentKural.category} • ${currentKural.chapter}',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
