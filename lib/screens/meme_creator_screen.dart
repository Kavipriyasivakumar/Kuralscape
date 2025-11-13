import 'package:flutter/material.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/kural.dart';

class MemeCreatorScreen extends StatefulWidget {
  const MemeCreatorScreen({super.key});

  @override
  State<MemeCreatorScreen> createState() => _MemeCreatorScreenState();
}

class _MemeCreatorScreenState extends State<MemeCreatorScreen> {
  final ScreenshotController _screenshotController = ScreenshotController();
  final TextEditingController _captionController = TextEditingController();
  Kural? selectedKural;
  String selectedTemplate = 'template1';
  String selectedEmoji = '😂';

  final List<String> templates = ['template1', 'template2', 'template3'];
  final List<String> emojis = ['😂', '🔥', '💯', '✨', '💪', '🎯', '❤️', '🙌'];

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
          'Create Meme',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF2F4F4F),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.check, size: 20, color: Colors.white),
            ),
            onPressed: _saveMeme,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Meme Preview
            Screenshot(
              controller: _screenshotController,
              child: Container(
                width: double.infinity,
                height: 400,
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _getTemplateColor(),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark ? const Color(0xFF3A3A3A) : const Color(0xFF2F4F4F),
                    width: 3,
                  ),
                ),
                child: Stack(
                  children: [
                    if (selectedKural != null)
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              selectedKural!.tamil,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                height: 1.6,
                              ),
                            ),
                            const SizedBox(height: 20),
                            if (_captionController.text.isNotEmpty)
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.6),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      selectedEmoji,
                                      style: const TextStyle(fontSize: 24),
                                    ),
                                    const SizedBox(width: 8),
                                    Flexible(
                                      child: Text(
                                        _captionController.text,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      )
                    else
                      const Center(
                        child: Text(
                          'Select a Kural to start',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white70,
                          ),
                        ),
                      ),
                    Positioned(
                      bottom: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          selectedKural != null
                              ? 'From Thirukkural - Chapter ${selectedKural!.chapter}'
                              : 'From Thirukkural',
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Controls
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Select Kural',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<Kural>(
                    value: selectedKural,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    hint: const Text('Choose a Kural'),
                    items: KuralData.getSampleKurals().map((kural) {
                      return DropdownMenuItem(
                        value: kural,
                        child: Text('Kural #${kural.number}'),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedKural = value;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Add Caption',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _captionController,
                    decoration: InputDecoration(
                      hintText: 'Add your funny caption...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    onChanged: (value) {
                      setState(() {});
                    },
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Choose Emoji',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: emojis.map((emoji) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedEmoji = emoji;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: selectedEmoji == emoji
                                ? (isDark ? const Color(0xFF3A3A3A) : const Color(0xFFF0F0F0))
                                : Colors.transparent,
                            border: Border.all(
                              color: selectedEmoji == emoji
                                  ? (isDark ? Colors.white70 : Colors.black54)
                                  : Colors.grey,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(emoji, style: const TextStyle(fontSize: 24)),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Choose Template',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: templates.map((template) {
                      return Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedTemplate = template;
                            });
                          },
                          child: Container(
                            height: 60,
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              color: _getTemplateColorByName(template),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: selectedTemplate == template
                                    ? (isDark ? Colors.white70 : Colors.black54)
                                    : Colors.transparent,
                                width: 3,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getTemplateColor() {
    return _getTemplateColorByName(selectedTemplate);
  }

  Color _getTemplateColorByName(String template) {
    switch (template) {
      case 'template1':
        return const Color(0xFF6A1B9A);
      case 'template2':
        return const Color(0xFF00838F);
      case 'template3':
        return const Color(0xFFD84315);
      default:
        return const Color(0xFF6A1B9A);
    }
  }

  Future<void> _saveMeme() async {
    if (selectedKural == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a Kural first')),
      );
      return;
    }

    try {
      final image = await _screenshotController.capture();
      if (image != null) {
        final directory = await getTemporaryDirectory();
        final imagePath = '${directory.path}/meme_${DateTime.now().millisecondsSinceEpoch}.png';
        final imageFile = File(imagePath);
        await imageFile.writeAsBytes(image);
        
        await Share.shareXFiles(
          [XFile(imagePath)],
          text: 'My Thirukkural Meme! ${_captionController.text}',
        );
        
        if (mounted) {
          Navigator.pop(context);
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error creating meme: $e')),
      );
    }
  }

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }
}
