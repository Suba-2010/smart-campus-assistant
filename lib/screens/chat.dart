import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> messages = [];

  void sendMessage() {
    String userText = _controller.text.trim();
    if (userText.isEmpty) return;

    setState(() {
      messages.add({"sender": "user", "text": userText});
    });

    String botReply = getBotReply(userText);

    setState(() {
      messages.add({"sender": "bot", "text": botReply});
    });

    _controller.clear();
  }

  String getBotReply(String text) {
    text = text.toLowerCase();

    if (text.contains("exam")) {
      return "Semester exams start from March 10.";
    } else if (text.contains("event")) {
      return "TechSprint workshop is scheduled today at 2 PM.";
    } else if (text.contains("hall")) {
      return "The seminar hall is in the main academic block.";
    } else {
      return "Sorry, I can help only with campus-related queries.";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Smart Campus Assistant"),
      ),
      body: Column(
        children: [

          // ✅ OPTION 2: QUICK SUGGESTION CHIPS
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Wrap(
              spacing: 8,
              children: [
                ActionChip(
                  label: const Text("Exam"),
                  onPressed: () {
                    _controller.text = "exam";
                    sendMessage();
                  },
                ),
                ActionChip(
                  label: const Text("Events"),
                  onPressed: () {
                    _controller.text = "event";
                    sendMessage();
                  },
                ),
                ActionChip(
                  label: const Text("Hall"),
                  onPressed: () {
                    _controller.text = "hall";
                    sendMessage();
                  },
                ),
              ],
            ),
          ),

          // ✅ CHAT MESSAGES
          Expanded(
            child: messages.isEmpty
                ? const Center(
              child: Text(
                "👋 Hi! Ask me about exams, events, or locations.",
                textAlign: TextAlign.center,
              ),
            )
                : ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];
                bool isUser = msg["sender"] == "user";

                return Align(
                  alignment: isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isUser
                          ? Colors.blue.shade100
                          : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(msg["text"]!),
                  ),
                );
              },
            ),
          ),

          // ✅ INPUT BOX
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "Ask something...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
