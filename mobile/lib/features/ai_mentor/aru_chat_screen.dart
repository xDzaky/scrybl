import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/models/aru_pose.dart';
import '../../core/widgets/aru_speech_card.dart';
import '../../core/widgets/scrybl_ui.dart';

class AruChatScreen extends StatefulWidget {
  const AruChatScreen({super.key});

  @override
  State<AruChatScreen> createState() => _AruChatScreenState();
}

class _AruChatScreenState extends State<AruChatScreen> {
  final _input = TextEditingController();
  final List<(bool isUser, String text)> _messages = [
    (false, 'Halo! Ada rumus atau materi teks yang masih bikin bingung?'),
  ];

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _send() {
    final txt = _input.text.trim();
    if (txt.isEmpty) return;
    setState(() {
      _messages.add((true, txt));
      _messages.add((false, 'Oke, kita pecah pelan-pelan ya. Coba cek dulu bagian mana yang paling belum jelas dari konsep itu.'));
      _input.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Mentor • Aru')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Center(
                  child: AruSpeechCard(
                    pose: AruPose.defaultPose,
                    bubbleText: 'Tanya apa aja soal materi teksmu.',
                    avatarSize: 72,
                  ),
                ),
                const SizedBox(height: 16),
                ..._messages.map((m) {
                  final (isUser, text) = m;
                  return Align(
                    alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      constraints: const BoxConstraints(maxWidth: 280),
                      decoration: BoxDecoration(
                        color: isUser ? ScryblColors.primary : ScryblColors.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: isUser ? null : Border.all(color: ScryblColors.border),
                      ),
                      child: Text(
                        text,
                        style: ScryblTypography.body(13, color: isUser ? Colors.white : ScryblColors.ink),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _input,
                      onSubmitted: (_) => _send(),
                      decoration: InputDecoration(
                        hintText: 'Tanya Aru…',
                        filled: true,
                        fillColor: ScryblColors.surface,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: ScryblColors.border),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: _send,
                    style: IconButton.styleFrom(backgroundColor: ScryblColors.primary),
                    icon: const Icon(Icons.send_rounded, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
