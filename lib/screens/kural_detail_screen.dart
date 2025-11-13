import 'package:flutter/material.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/kural.dart';
import '../models/favorites.dart';
import '../models/streak.dart';
import '../utils/app_localizations.dart';

class KuralDetailScreen extends StatefulWidget {
  final Kural kural;

  const KuralDetailScreen({super.key, required this.kural});

  @override
  State<KuralDetailScreen> createState() => _KuralDetailScreenState();
}

class _KuralDetailScreenState extends State<KuralDetailScreen> {
  final ScreenshotController _screenshotController = ScreenshotController();
  final TextEditingController _commentController = TextEditingController();
  final FavoritesManager _favoritesManager = FavoritesManager();
  final StreakManager _streakManager = StreakManager();
  final FlutterTts _flutterTts = FlutterTts();
  bool isLiked = false;
  bool isFavorite = false;
  bool isRead = false;
  bool isPlayingTamil = false;
  bool isPlayingEnglish = false;
  final List<String> comments = [];

  @override
  void initState() {
    super.initState();
    isFavorite = _favoritesManager.isFavorite(widget.kural.number);
    isRead = _streakManager.completedKurals.contains(widget.kural.number);
    
    // Initialize TTS
    _initTts();
    
    // Mark as read when opened
    if (!isRead) {
      _streakManager.markKuralAsRead(widget.kural.number);
      setState(() {
        isRead = true;
      });
      
      // Check if Athigaram is completed
      final athigaram = AthigaramData.getAthigaramForKural(widget.kural.number);
      if (athigaram != null) {
        _checkAthigaramCompletion(athigaram);
      }
    }
  }

  Future<void> _initTts() async {
    await _flutterTts.setVolume(1.0);
    await _flutterTts.setSpeechRate(0.4);
    await _flutterTts.setPitch(1.0);
    
    _flutterTts.setCompletionHandler(() {
      setState(() {
        isPlayingTamil = false;
        isPlayingEnglish = false;
      });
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
      await _flutterTts.speak(widget.kural.tamil);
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
      await _flutterTts.speak(widget.kural.english);
    }
  }

  void _checkAthigaramCompletion(Athigaram athigaram) {
    bool allCompleted = true;
    for (int i = athigaram.startKural; i <= athigaram.endKural; i++) {
      if (!_streakManager.completedKurals.contains(i)) {
        allCompleted = false;
        break;
      }
    }
    
    if (allCompleted && !_streakManager.isAthigaramCompleted(athigaram.name)) {
      _streakManager.completedAthigarams.add(athigaram.name);
      _showAthigaramCompletionDialog(athigaram);
    }
  }

  void _showAthigaramCompletionDialog(Athigaram athigaram) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Text(athigaram.icon, style: const TextStyle(fontSize: 32)),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Badge Unlocked!',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.emoji_events,
              size: 64,
              color: isDark ? Colors.white70 : Colors.black54,
            ),
            const SizedBox(height: 16),
            Text(
              athigaram.tamilName,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              athigaram.name,
              style: const TextStyle(fontSize: 14),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              'You completed all ${athigaram.totalKurals} Kurals in this chapter!',
              style: const TextStyle(fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Awesome!',
              style: TextStyle(
                color: isDark ? Colors.white70 : Colors.black54,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _shareAsImage() async {
    try {
      final image = await _screenshotController.capture();
      if (image != null) {
        final directory = await getTemporaryDirectory();
        final imagePath = '${directory.path}/kural_${widget.kural.number}.png';
        final imageFile = File(imagePath);
        await imageFile.writeAsBytes(image);
        
        await Share.shareXFiles(
          [XFile(imagePath)],
          text: 'Thirukural #${widget.kural.number}',
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error sharing image: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final languageCode = Localizations.localeOf(context).languageCode;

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
        title: Text(
          'Kural #${widget.kural.number}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.red : (isDark ? Colors.white : Colors.black87),
                size: 20,
              ),
            ),
            onPressed: () {
              setState(() {
                _favoritesManager.toggleFavorite(widget.kural);
                isFavorite = !isFavorite;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isFavorite
                        ? '💛 Added to My Playlist'
                        : 'Removed from playlist',
                  ),
                  duration: const Duration(seconds: 1),
                  backgroundColor: const Color(0xFF2F4F4F),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            },
          ),
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.share, size: 20),
            ),
            onPressed: () {
              setState(() {
                widget.kural.shares++;
              });
              Share.share(
                'Thirukural #${widget.kural.number}\n\n${widget.kural.getTranslation(languageCode)}',
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
        child: Column(
          children: [
            Screenshot(
              controller: _screenshotController,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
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
                            'திருக்குறள் #${widget.kural.number}',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            widget.kural.tamil,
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
                            widget.kural.transliteration,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              fontStyle: FontStyle.italic,
                              color: isDark ? Colors.white70 : Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTranslationCard(
                    'English',
                    widget.kural.english,
                    isDark,
                  ),
                  const SizedBox(height: 16),
                  _buildTranslationCard(
                    'हिंदी',
                    widget.kural.hindi,
                    isDark,
                  ),
                  const SizedBox(height: 16),
                  _buildTranslationCard(
                    'ಕನ್ನಡ',
                    widget.kural.kannada,
                    isDark,
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF3A3A3A) : const Color(0xFFF0F0F0),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.category_rounded,
                          color: isDark ? Colors.white70 : Colors.black54,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Category',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: isDark ? Colors.white70 : Colors.black54,
                                ),
                              ),
                              Text(
                                widget.kural.category,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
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
                          label: Text(isPlayingTamil ? 'Stop Tamil' : 'Play Tamil'),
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
                          label: Text(isPlayingEnglish ? 'Stop English' : 'Play English'),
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
                  const SizedBox(height: 24),
                  // Like, Comment, Share buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildActionButton(
                        icon: isLiked ? Icons.favorite : Icons.favorite_border,
                        label: '${widget.kural.likes + (isLiked ? 1 : 0)}',
                        color: isLiked ? Colors.red : null,
                        onTap: () {
                          setState(() {
                            isLiked = !isLiked;
                          });
                        },
                      ),
                      _buildActionButton(
                        icon: Icons.comment_outlined,
                        label: '${widget.kural.comments + comments.length}',
                        onTap: () {},
                      ),
                      _buildActionButton(
                        icon: Icons.share_outlined,
                        label: widget.kural.shares.toString(),
                        onTap: () {
                          setState(() {
                            widget.kural.shares++;
                          });
                          Share.share(
                            'Thirukural #${widget.kural.number}\n\n${widget.kural.getTranslation(languageCode)}',
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 16),
                  Text(
                    'Comments (${comments.length})',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...comments.map((comment) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF2A2A2A) : Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(comment),
                    ),
                  )),
                ],
              ),
            ),
          ],
        ),
            ),
          ),
          // Comment input
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 5,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _commentController,
                    decoration: InputDecoration(
                      hintText: 'Add a comment...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: Icon(
                    Icons.send,
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                  onPressed: () {
                    if (_commentController.text.isNotEmpty) {
                      setState(() {
                        comments.add(_commentController.text);
                        widget.kural.comments++;
                        _commentController.clear();
                      });
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    Color? color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, size: 28, color: color ?? Colors.grey),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _commentController.dispose();
    _flutterTts.stop();
    super.dispose();
  }

  Widget _buildTranslationCard(String language, String translation, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            language,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white70 : Colors.black54,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            translation,
            style: TextStyle(
              fontSize: 16,
              height: 1.5,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
