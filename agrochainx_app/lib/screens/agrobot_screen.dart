import 'package:flutter/material.dart';

class AgrobotScreen extends StatefulWidget {
  const AgrobotScreen({super.key});

  @override
  State<AgrobotScreen> createState() => _AgrobotScreenState();
}

class _AgrobotScreenState extends State<AgrobotScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, String>> _messages = []; // {'sender': 'user/agrobot', 'text': 'message'}

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    setState(() {
      _messages.add({'sender': 'user', 'text': _messageController.text.trim()});
      _messageController.clear();
    });

    // Simulate Agrobot response after a short delay
    _simulateAgrobotResponse(_messages.last['text']!);
  }

  void _simulateAgrobotResponse(String userMessage) async {
    // Basic keyword-based response for demo purposes
    String response;
    userMessage = userMessage.toLowerCase();

    if (userMessage.contains('hello') || userMessage.contains('hi')) {
      response = 'Hello! How can Agrobot assist you today?';
    } else if (userMessage.contains('weather')) {
      response = 'The current weather in your area is sunny with a chance of showers later this afternoon.';
    } else if (userMessage.contains('market price') || userMessage.contains('commodity')) {
      response = 'You can find real-time market data in the "Explore" section under "Market Insights."';
    } else if (userMessage.contains('disease') || userMessage.contains('pest')) {
      response = 'For plant disease identification, please use the AI Insight tool in the "Explore" section. It requires an image of the affected plant.';
    } else if (userMessage.contains('help')) {
      response = 'I can help with general agricultural queries, market info, or direct you to specific app features. What do you need?';
    } else if (userMessage.contains('wallet') || userMessage.contains('balance')) {
      response = 'To check your wallet balance or transactions, please navigate to the "Wallet" section of the app.';
    }
    else if (userMessage.contains('optimise farm')) {
      response = 'Agrobot can help analyze your farming data for optimal crop rotation, fertilization schedules, and water usage based on your historical data and local conditions.';
    } else if (userMessage.contains('yield forecast')) {
      response = 'For yield forecasts, Agrobot uses predictive models based on weather patterns, soil data, and historical performance. Please ensure your farm data is up-to-date.';
    }
    else {
      response = "I'm still learning, but I can assist with many agriculture-related questions! Try asking about weather, market prices, or optimizing your farm.";
    }

    await Future.delayed(const Duration(seconds: 1)); // Simulate processing time

    setState(() {
      _messages.add({'sender': 'agrobot', 'text': response});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        title: const Text(
          'Agrobot Assistant',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.psychology_outlined, color: Color(0xFF8B949E), size: 60),
                        const SizedBox(height: 16),
                        Text(
                          'How can Agrobot assist you today?',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontFamily: 'Inter',
                                color: const Color(0xFF8B949E),
                              ),
                        ),
                        const SizedBox(height: 8),
                         const Padding(
                           padding: EdgeInsets.symmetric(horizontal: 48.0),
                           child: Text(
                             'I can provide quick answers, market insights, and guidance for your farming needs.',
                             textAlign: TextAlign.center,
                             style: TextStyle(
                               fontFamily: 'Inter',
                               fontSize: 14,
                               color: Color(0xFF8B949E),
                             ),
                           ),
                         ),
                        const SizedBox(height: 24),
                        Wrap(
                          spacing: 8.0,
                          runSpacing: 8.0,
                          children: [
                            _buildSuggestionChip('What\'s the weather today?'),
                            _buildSuggestionChip('Current wheat price?'),
                            _buildSuggestionChip('Help me optimize my farm.'),
                          ],
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16.0),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final message = _messages[index];
                      final bool isUser = message['sender'] == 'user';
                      return Align(
                        alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 4.0),
                          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
                          decoration: BoxDecoration(
                            color: isUser ? const Color(0xFF1FBF75) : const Color(0xFF161B22),
                            borderRadius: BorderRadius.only(
                              topLeft: const Radius.circular(16),
                              topRight: const Radius.circular(16),
                              bottomLeft: isUser ? const Radius.circular(16) : const Radius.circular(4),
                              bottomRight: isUser ? const Radius.circular(4) : const Radius.circular(16),
                            ),
                          ),
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width * 0.75,
                          ),
                          child: Text(
                            message['text']!,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              color: isUser ? Colors.white : Colors.white.withOpacity(0.9),
                              fontSize: 15,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    style: const TextStyle(color: Colors.white, fontFamily: 'Inter'),
                    decoration: InputDecoration(
                      hintText: 'Ask Agrobot anything...',
                      hintStyle: const TextStyle(color: Color(0xFF8B949E), fontFamily: 'Inter'),
                      filled: true,
                      fillColor: const Color(0xFF161B22),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24.0),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 14.0),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF1FBF75),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionChip(String text) {
    return GestureDetector(
      onTap: () {
        _messageController.text = text;
        _sendMessage();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF161B22),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontFamily: 'Inter',
            color: Color(0xFF8B949E),
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}