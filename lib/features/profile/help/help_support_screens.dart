import 'package:flutter/material.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../transfer/fiat/widgets/fiat_form_widgets.dart';

class HelpSupportHubScreen extends StatefulWidget {
  const HelpSupportHubScreen({super.key});

  @override
  State<HelpSupportHubScreen> createState() => _HelpSupportHubScreenState();
}

class _HelpSupportHubScreenState extends State<HelpSupportHubScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  static const _faqs = [
    (
      category: 'Account & Verification',
      question: 'What documents are required for verification?',
      answer:
          'Depending on your country of residence and verification requirements, you may be asked to provide a valid government-issued ID, proof of address, a selfie or other supporting documents.',
    ),
    (
      category: 'Transfers & Payments',
      question: 'Can I cancel a transfer?',
      answer:
          'A transfer may only be cancelled if it has not already been processed or completed. Contact customer support immediately if you need assistance.',
    ),
    (
      category: 'Transfers & Payments',
      question: 'What if my transfer is completed but not received?',
      answer:
          'Check your transaction status first. If the transfer is marked completed but the recipient has not received the funds, contact our support team with your transaction reference.',
    ),
    (
      category: 'Wallets & Currencies',
      question: 'Which cryptocurrencies are supported?',
      answer:
          'Supported cryptocurrencies may include Bitcoin (BTC), Ethereum (ETH), Tether (USDT) and USD Coin (USDC), subject to regional availability and provider support.',
    ),
    (
      category: 'Security & Privacy',
      question: 'What should I do if I forget my password?',
      answer:
          'Select Forgot Password on the login screen and follow the instructions to reset your password.',
    ),
    (
      category: 'Security & Privacy',
      question: 'Will Framela Pay ask for my password or OTP?',
      answer:
          'Never disclose your password, PIN or one-time verification code to anyone. Framela Pay support should never ask you to share these confidential security credentials.',
    ),
    (
      category: 'Customer Support',
      question: 'How can I contact Framela Pay customer support?',
      answer:
          'You can contact our support team through the Help & Support section of the application or through our official communication channels.',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _faqs.where((f) {
      if (_query.isEmpty) return true;
      final q = _query.toLowerCase();
      return f.question.toLowerCase().contains(q) ||
          f.category.toLowerCase().contains(q) ||
          f.answer.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.pageGrey,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: const BackButton(color: AppColors.primaryDark),
        title: const Text(
          'Help & Support',
          style: TextStyle(
            color: AppColors.primaryDark,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _searchController,
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  hintText: 'Search help articles...',
                  prefixIcon:
                      const Icon(Icons.search, color: AppColors.textGrey),
                  filled: true,
                  fillColor: AppColors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.divider),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.divider),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Contact Options',
                style: TextStyle(
                  color: AppColors.primaryDark,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              _HelpActionTile(
                icon: Icons.chat_bubble_outline_rounded,
                title: 'Live Support',
                subtitle: 'Chat with our support team',
                onTap: () =>
                    Navigator.pushNamed(context, AppRoutes.liveSupportChat),
              ),
              const SizedBox(height: 10),
              _HelpActionTile(
                icon: Icons.confirmation_number_outlined,
                title: 'Submit a Ticket',
                subtitle: 'Report an issue or transaction problem',
                onTap: () =>
                    Navigator.pushNamed(context, AppRoutes.submitSupportTicket),
              ),
              const SizedBox(height: 20),
              const Text(
                'Frequently Asked Questions',
                style: TextStyle(
                  color: AppColors.primaryDark,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              ...filtered.map(
                (faq) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(color: AppColors.divider),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: ExpansionTile(
                      tilePadding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 2),
                      childrenPadding:
                          const EdgeInsets.fromLTRB(14, 0, 14, 14),
                      title: Text(
                        faq.question,
                        style: const TextStyle(
                          color: AppColors.primaryDark,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        faq.category,
                        style: const TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 11,
                        ),
                      ),
                      children: [
                        Text(
                          faq.answer,
                          style: const TextStyle(
                            color: AppColors.neutral40,
                            fontSize: 12,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LiveSupportChatScreen extends StatefulWidget {
  const LiveSupportChatScreen({super.key});

  @override
  State<LiveSupportChatScreen> createState() => _LiveSupportChatScreenState();
}

class _LiveSupportChatScreenState extends State<LiveSupportChatScreen> {
  final _msgController = TextEditingController();
  final List<({bool isUser, String text, String time})> _messages = [
    (
      isUser: false,
      text:
          'Hi there! Welcome to FramelaPay Support. How can we help you today?',
      time: '10:40 AM',
    ),
    (
      isUser: true,
      text: 'Hi, I need help with a transfer that has not arrived yet.',
      time: '10:41 AM',
    ),
    (
      isUser: false,
      text:
          'Please share the transaction reference and our team will check it right away.',
      time: '10:41 AM',
    ),
  ];

  @override
  void dispose() {
    _msgController.dispose();
    super.dispose();
  }

  void _send() {
    final text = _msgController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add((isUser: true, text: text, time: 'Now'));
      _msgController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageGrey,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: const BackButton(color: AppColors.primaryDark),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Live Support',
              style: TextStyle(
                color: AppColors.primaryDark,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              'Typically replies in a few minutes',
              style: TextStyle(color: AppColors.textGrey, fontSize: 11),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final m = _messages[index];
                  return Align(
                    alignment: m.isUser
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      constraints: const BoxConstraints(maxWidth: 260),
                      decoration: BoxDecoration(
                        color:
                            m.isUser ? AppColors.primaryDark : AppColors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: m.isUser
                            ? null
                            : Border.all(color: AppColors.divider),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            m.text,
                            style: TextStyle(
                              color: m.isUser
                                  ? AppColors.white
                                  : AppColors.primaryDark,
                              fontSize: 13,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            m.time,
                            style: TextStyle(
                              color: m.isUser
                                  ? AppColors.white.withValues(alpha: 0.7)
                                  : AppColors.textGrey,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
              decoration: const BoxDecoration(
                color: AppColors.white,
                border: Border(top: BorderSide(color: AppColors.divider)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _msgController,
                      decoration: InputDecoration(
                        hintText: 'Type your message...',
                        filled: true,
                        fillColor: AppColors.pageGrey,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    backgroundColor: AppColors.primaryDark,
                    child: IconButton(
                      icon: const Icon(Icons.send_rounded,
                          color: AppColors.white, size: 18),
                      onPressed: _send,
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
}

class SubmitSupportTicketScreen extends StatefulWidget {
  const SubmitSupportTicketScreen({super.key});

  @override
  State<SubmitSupportTicketScreen> createState() =>
      _SubmitSupportTicketScreenState();
}

class _SubmitSupportTicketScreenState extends State<SubmitSupportTicketScreen> {
  String _category = 'Transfers & Payments';
  final _refController = TextEditingController();
  final _descController = TextEditingController();

  static const _categories = [
    'Transfers & Payments',
    'Account & Verification',
    'Wallets & Currencies',
    'Security & Privacy',
    'Other',
  ];

  @override
  void dispose() {
    _refController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageGrey,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: const BackButton(color: AppColors.primaryDark),
        title: const Text(
          'Submit a Ticket',
          style: TextStyle(
            color: AppColors.primaryDark,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Category',
                style: TextStyle(
                  color: AppColors.primaryDark,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.divider),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _category,
                    isExpanded: true,
                    items: _categories
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _category = v);
                    },
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Transaction reference (optional)',
                style: TextStyle(
                  color: AppColors.primaryDark,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _refController,
                decoration: InputDecoration(
                  hintText: 'e.g. FRM-20261010-10429',
                  filled: true,
                  fillColor: AppColors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.divider),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Describe your issue',
                style: TextStyle(
                  color: AppColors.primaryDark,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _descController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: 'Include relevant details...',
                  filled: true,
                  fillColor: AppColors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.divider),
                  ),
                ),
              ),
              const Spacer(),
              PrimaryButton(
                'Submit Ticket',
                onPressed: () => Navigator.pushNamed(
                  context,
                  AppRoutes.supportTicketSubmitted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SupportTicketSubmittedScreen extends StatelessWidget {
  const SupportTicketSubmittedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageGrey,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                  color: AppColors.success,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: AppColors.white,
                  size: 26,
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Support request submitted',
                style: TextStyle(
                  color: AppColors.primaryDark,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Reference: FRM-SUP-10429. Our support team will get back to you shortly.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textGrey, fontSize: 13),
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                'Back to Home',
                onPressed: () => Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.home,
                  (route) => false,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HelpActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _HelpActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFFEAF2FF),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: AppColors.primary50, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.primaryDark,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppColors.textGrey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.textGrey),
          ],
        ),
      ),
    );
  }
}
