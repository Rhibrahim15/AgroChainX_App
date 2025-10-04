import 'package:flutter/material.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        title: const Text(
          'Help & Support',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Frequently Asked Questions',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            _buildFaqSection(context),
            const SizedBox(height: 32),

            const Text(
              'Need More Help?',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            _buildSupportOptions(context),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildFaqSection(BuildContext context) {
    final List<Map<String, String>> faqs = [
      {
        'question': 'How do I add funds to my wallet?',
        'answer':
            'You can add funds by navigating to the Wallet screen, selecting "Fund," and choosing your preferred method like bank transfer or connecting a card.',
      },
      {
        'question': 'What are the fees for marketplace transactions?',
        'answer':
            'Marketplace transaction fees vary depending on the product category and payment method. A detailed breakdown is available during checkout.',
      },
      {
        'question': 'How can I track my order?',
        'answer':
            'After a successful purchase, go to "My Orders" in your Profile, select the order, and you\'ll see the shipment tracking details.',
      },
      {
        'question': 'Is my seed phrase truly secure?',
        'answer':
            'Your seed phrase is highly sensitive and should never be shared. AgrochainX does not store your seed phrase on its servers. It is crucial to back it up offline in a safe place.',
      },
      {
        'question': 'How do I list a product for sale?',
        'answer':
            'Go to the Marketplace screen and tap the "Sell Product" floating action button. Fill in the product details, upload an image, and submit.',
      },
    ];

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: faqs.length,
        itemBuilder: (context, index) {
          final faq = faqs[index];
          return ExpansionTile(
            iconColor: const Color(0xFF1FBF75),
            collapsedIconColor: const Color(0xFF8B949E),
            title: Text(
              faq['question']!,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w500,
                fontSize: 16,
                color: Colors.white,
              ),
            ),
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 12.0),
                child: Text(
                  faq['answer']!,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    color: Color(0xFF8B949E),
                    height: 1.5,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSupportOptions(BuildContext context) {
    return Column(
      children: [
        _buildSupportTile(
          context,
          icon: Icons.chat_bubble_outline,
          title: 'Live Chat Support',
          subtitle: 'Get instant help from our agents',
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Opening Live Chat...')),
            );
          },
        ),
        _buildSupportTile(
          context,
          icon: Icons.email_outlined,
          title: 'Email Support',
          subtitle: 'Send us an email with your queries',
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Opening Email Client...')),
            );
          },
        ),
        _buildSupportTile(
          context,
          icon: Icons.phone_outlined,
          title: 'Call Us',
          subtitle: 'Speak to our support team directly',
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Initiating Call...')),
            );
          },
        ),
      ],
    );
  }

  Widget _buildSupportTile(
      BuildContext context, {
        required IconData icon,
        required String title,
        required String subtitle,
        required VoidCallback onTap,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: const Color(0xFF161B22),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF1FBF75), size: 28),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13,
                      color: Color(0xFF8B949E),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Color(0xFF8B949E), size: 16),
          ],
        ),
      ),
    );
  }
}