import 'package:flutter/material.dart';
import '../services/ingredient_analyzer.dart';
class EcoChatOverlayScreen extends StatefulWidget {
  const EcoChatOverlayScreen({super.key});

  @override
  State<EcoChatOverlayScreen> createState() => _EcoChatOverlayScreenState();
}

class _EcoChatOverlayScreenState extends State<EcoChatOverlayScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<_Msg> _messages = [
    _Msg.bot(
      "Hi! 🌿 Ask me about cosmetic ingredients, eco-friendliness, packaging, microplastics, cruelty-free, and allergens.",
    ),
  ];
  bool _isTyping = false;
  Future<void> _send() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    // 1) добавляем сообщение пользователя
    setState(() {
      _messages.add(_Msg.user(text));
      _isTyping = true; // ✅ включаем typing
    });

    _controller.clear();

    // 2) делаем небольшую задержку (как будто бот печатает)
    await Future.delayed(const Duration(milliseconds: 900));

    // 3) генерируем ответ
    final answer = _ecoAnswer(text);

    // 4) добавляем ответ бота
    if (!mounted) return;
    setState(() {
      _messages.add(_Msg.bot(answer));
      _isTyping = false; // ✅ выключаем typing
    });
  }

  String _ecoAnswer(String input) {
    final t = input.toLowerCase().trim();

    //  если пользователь вставил состав (INCI), анализируем
    final looksLikeInci =
        t.contains(',') ||
            t.contains('parfum') ||
            t.contains('fragrance') ||
            t.contains('sodium') ||
            t.contains('poly') ||
            t.contains('dimethicone') ||
            t.split(' ').length > 10;

    if (looksLikeInci) {
      final result = IngredientAnalyzer.analyze(input);
      return result.toPrettyText();
    }

    //  если вопрос обычный — короткие советы
    if (t.contains('eco') || t.contains('green')) {
      return "Eco tip 🌿: Choose refillable packaging, avoid microplastics (polyethylene/nylon-12), and prefer fragrance-free for sensitive skin.";
    }

    if (t.contains('allergen') || t.contains('sensitive')) {
      return "For sensitive skin: avoid strong fragrance, high alcohol, and patch test. If you paste INCI, I can analyze it offline.";
    }

    return "Send me the ingredient list (INCI) separated by commas — I’ll analyze eco + allergen risks offline 🌿";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.65), //  затемнение
      body: GestureDetector(
        onTap: () => Navigator.pop(context), // тап по фону закрывает
        child: Center(
          child: GestureDetector(
            onTap: () {}, // чтобы внутри не закрывало
            child: Container(
              width: MediaQuery.of(context).size.width * 0.92,
              height: MediaQuery.of(context).size.height * 0.72,
              decoration: BoxDecoration(
                color: const Color(0xFFF3F7EF),
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 18,
                    offset: Offset(0, 12),
                    color: Color(0x33000000),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // HEADER
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 12, 10, 8),
                    child: Row(
                      children: [
                        const Icon(Icons.eco, color: Color(0xFF2F3A2E)),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text(
                            "Eco Beauty Assistant",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF2F3A2E),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                  ),

                  const Divider(height: 1),

                  // MESSAGES
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(14),
                      itemCount: _messages.length + (_isTyping ? 1 : 0),
                      itemBuilder: (context, i) {
                        //  если typing включен — последний элемент будет typing bubble
                        if (_isTyping && i == _messages.length) {
                          return const Align(
                            alignment: Alignment.centerLeft,
                            child: _TypingBubble(),
                          );
                        }

                        final m = _messages[i];
                        final isUser = m.isUser;

                        return Align(
                          alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                          child: Container(
                            constraints: BoxConstraints(
                              maxWidth: MediaQuery.of(context).size.width * 0.72,
                            ),
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isUser ? const Color(0xFFF29AAA) : const Color(0xFFC7D5BF),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Text(
                              m.text,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                height: 1.3,
                                color: Color(0xFF2F3A2E),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const Divider(height: 1),

                  // INPUT
                  Padding(
                    padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFC7D5BF),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: TextField(
                              controller: _controller,
                              decoration: const InputDecoration(
                                hintText: "Type your question...",
                                border: InputBorder.none,
                              ),
                              onSubmitted: (_) => _send(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        InkWell(
                          onTap: _send,
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: const Color(0xFF2F3A2E),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(Icons.send, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Msg {
  final bool isUser;
  final String text;

  const _Msg._(this.isUser, this.text);

  factory _Msg.user(String t) => _Msg._(true, t);
  factory _Msg.bot(String t) => _Msg._(false, t);
}
class _TypingBubble extends StatefulWidget {
  const _TypingBubble();

  @override
  State<_TypingBubble> createState() => _TypingBubbleState();
}

class _TypingBubbleState extends State<_TypingBubble>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFC7D5BF),
        borderRadius: BorderRadius.circular(18),
      ),
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, __) {
          final v = _c.value;
          final dots = (v < 0.33)
              ? '.'
              : (v < 0.66)
              ? '..'
              : '...';
          return Text(
            'Typing$dots',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF2F3A2E),
            ),
          );
        },
      ),
    );
  }
}