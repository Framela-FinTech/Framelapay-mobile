import 'package:flutter/material.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../transfer/fiat/widgets/fiat_form_widgets.dart';

class WithdrawAddBankScreen extends StatefulWidget {
  const WithdrawAddBankScreen({super.key});

  @override
  State<WithdrawAddBankScreen> createState() => _WithdrawAddBankScreenState();
}

class _WithdrawAddBankScreenState extends State<WithdrawAddBankScreen> {
  final _holderController = TextEditingController(text: 'Cynthia Nkechi');
  final _bankController = TextEditingController(text: 'EUR Bank');
  final _accountController = TextEditingController(text: '440532013000');

  @override
  void dispose() {
    _holderController.dispose();
    _bankController.dispose();
    _accountController.dispose();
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
          'Add Bank Account',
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
              _FieldLabel('Withdrawal account holder'),
              const SizedBox(height: 6),
              _WhiteInput(controller: _holderController),
              const SizedBox(height: 14),
              _FieldLabel('Withdrawal bank'),
              const SizedBox(height: 6),
              _WhiteInput(controller: _bankController),
              const SizedBox(height: 14),
              _FieldLabel('Withdrawal Account'),
              const SizedBox(height: 6),
              _WhiteInput(controller: _accountController),
              const Spacer(),
              PrimaryButton(
                'Verify Account',
                onPressed: () => Navigator.pushNamed(
                  context,
                  AppRoutes.withdrawConfirmBank,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WithdrawConfirmBankScreen extends StatelessWidget {
  const WithdrawConfirmBankScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageGrey,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: const BackButton(color: AppColors.primaryDark),
        title: const Text(
          'Confirm Bank Account',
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
            children: [
              const SizedBox(height: 20),
              Container(
                width: 48, height: 48,
                decoration: const BoxDecoration(
                  color: AppColors.success,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: AppColors.white,
                  size: 24,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Account details checked',
                style: TextStyle(
                  color: AppColors.primaryDark,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Confirm this is your own bank account.',
                style: TextStyle(color: AppColors.textGrey, fontSize: 13),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.divider),
                ),
                child: const Column(
                  children: [
                    _DetailRow('Account holder', 'Cynthia Nkechi'),
                    SizedBox(height: 12),
                    Divider(height: 1, color: AppColors.divider),
                    SizedBox(height: 12),
                    _DetailRow('Bank', 'EUR Bank'),
                    SizedBox(height: 12),
                    Divider(height: 1, color: AppColors.divider),
                    SizedBox(height: 12),
                    _DetailRow('Account', '440532013000'),
                  ],
                ),
              ),
              const Spacer(),
              PrimaryButton(
                'Continue',
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.withdrawAmount),
              ),
              const SizedBox(height: 10),
              SecondaryButton(
                'Edit Details',
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WithdrawAmountScreen extends StatefulWidget {
  const WithdrawAmountScreen({super.key});

  @override
  State<WithdrawAmountScreen> createState() => _WithdrawAmountScreenState();
}

class _WithdrawAmountScreenState extends State<WithdrawAmountScreen> {
  final _amountController = TextEditingController(text: '480.00');

  @override
  void dispose() {
    _amountController.dispose();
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
          'Withdrawal Amount',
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
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.divider),
                ),
                child: const Column(
                  children: [
                    _DetailRow('Wallet', 'EUR'),
                    SizedBox(height: 10),
                    Divider(height: 1, color: AppColors.divider),
                    SizedBox(height: 10),
                    _DetailRow('Available to withdraw', '€1,000.00'),
                    SizedBox(height: 10),
                    Divider(height: 1, color: AppColors.divider),
                    SizedBox(height: 10),
                    _DetailRow('Destination', 'Demo EUR Bank ···· 3000'),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              _FieldLabel('Withdrawal amount'),
              const SizedBox(height: 6),
              _WhiteInput(
                controller: _amountController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () =>
                      setState(() => _amountController.text = '1000.00'),
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  child: const Text(
                    'Withdraw all available',
                    style: TextStyle(
                      color: AppColors.primary50,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
              const Spacer(),
              PrimaryButton(
                'Continue',
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.withdrawReview),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WithdrawReviewScreen extends StatelessWidget {
  const WithdrawReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageGrey,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: const BackButton(color: AppColors.primaryDark),
        title: const Text(
          'Review Withdrawal',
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
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.divider),
                ),
                child: const Column(
                  children: [
                    _DetailRow('From', 'EUR Wallet'),
                    SizedBox(height: 10),
                    _DetailRow('Account holder', 'Cynthia Nkechi'),
                    SizedBox(height: 10),
                    _DetailRow('Destination bank', 'Demo EUR Bank'),
                    SizedBox(height: 10),
                    _DetailRow('Account', '440532013000'),
                    SizedBox(height: 10),
                    Divider(height: 1, color: AppColors.divider),
                    SizedBox(height: 10),
                    _DetailRow('Withdrawal amount', '€480.00'),
                    SizedBox(height: 10),
                    _DetailRow('Fee', '€0.00'),
                    SizedBox(height: 10),
                    _DetailRow('Total deducted', '€480.00'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF2FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      color: AppColors.primary50,
                      size: 18,
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'This withdrawal does not affect your appeal or restore restricted features.',
                        style: TextStyle(
                          color: AppColors.primaryDark,
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              PrimaryButton(
                'Confirm Withdrawal',
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.withdrawSuccess),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WithdrawSuccessScreen extends StatelessWidget {
  const WithdrawSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageGrey,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: const BackButton(color: AppColors.primaryDark),
        title: const Text(
          'Withdrawal Successful',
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
            children: [
              const SizedBox(height: 24),
              Container(
                width: 52, height: 52,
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
                'Withdrawal completed',
                style: TextStyle(
                  color: AppColors.primaryDark,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Your eligible funds have been sent to your bank account. Your appeal remains under review.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textGrey,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.divider),
                ),
                child: const Column(
                  children: [
                    _DetailRow('Amount', '€480.00'),
                    SizedBox(height: 10),
                    Divider(height: 1, color: AppColors.divider),
                    SizedBox(height: 10),
                    _DetailRow('Bank', 'EUR Bank'),
                    SizedBox(height: 10),
                    Divider(height: 1, color: AppColors.divider),
                    SizedBox(height: 10),
                    _DetailRow('Reference', 'FRM-WD-10429'),
                  ],
                ),
              ),
              const Spacer(),
              PrimaryButton(
                'View Receipt',
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.withdrawReceipt),
              ),
              const SizedBox(height: 10),
              SecondaryButton(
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

class WithdrawReceiptScreen extends StatelessWidget {
  const WithdrawReceiptScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageGrey,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: const BackButton(color: AppColors.primaryDark),
        title: const Text(
          'Withdrawal receipt',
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
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.divider),
                ),
                child: const Column(
                  children: [
                    Text(
                      '€480.00',
                      style: TextStyle(
                        color: AppColors.primaryDark,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Withdrawal completed · Demo EUR Bank',
                      style: TextStyle(color: AppColors.textGrey, fontSize: 12),
                    ),
                    SizedBox(height: 16),
                    Divider(height: 1, color: AppColors.divider),
                    SizedBox(height: 12),
                    _DetailRow('From', 'EUR Wallet'),
                    SizedBox(height: 10),
                    _DetailRow('Account holder', 'Cynthia Nkechi'),
                    SizedBox(height: 10),
                    _DetailRow('Destination bank', 'Demo EUR Bank'),
                    SizedBox(height: 10),
                    _DetailRow('Account', '440532013000'),
                    SizedBox(height: 10),
                    _DetailRow('Withdrawal amount', '€480.00'),
                    SizedBox(height: 10),
                    _DetailRow('Fee', '€0.00'),
                    SizedBox(height: 10),
                    _DetailRow('Total deducted', '€480.00'),
                    SizedBox(height: 10),
                    _DetailRow('Reference', 'FRM-WD-10429'),
                    SizedBox(height: 10),
                    _DetailRow('Status', 'Completed'),
                  ],
                ),
              ),
              const Spacer(),
              PrimaryButton(
                'Share Receipt',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Receipt ready to share')),
                  );
                },
              ),
              const SizedBox(height: 10),
              SecondaryButton(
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

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.primaryDark,
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _WhiteInput extends StatelessWidget {
  final TextEditingController controller;
  final TextInputType? keyboardType;

  const _WhiteInput({required this.controller, this.keyboardType});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.divider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.divider),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppColors.textGrey, fontSize: 13),
        ),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.primaryDark,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
