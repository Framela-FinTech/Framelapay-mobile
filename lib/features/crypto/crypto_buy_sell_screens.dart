import 'package:flutter/material.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../transfer/fiat/widgets/fiat_form_widgets.dart';

class CryptoHubScreen extends StatefulWidget {
  const CryptoHubScreen({super.key});

  @override
  State<CryptoHubScreen> createState() => _CryptoHubScreenState();
}

class _CryptoHubScreenState extends State<CryptoHubScreen> {
  bool _isBuy = true;
  String _coin = 'Bitcoin (BTC)';
  String _network = 'Bitcoin network';
  final _amountController = TextEditingController(text: '500.00');

  static const _coins = [
    'Bitcoin (BTC)',
    'Ethereum (ETH)',
    'Tether (USDT)',
    'USD Coin (USDC)',
    'Solana (SOL)',
  ];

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
          'Crypto',
          style: TextStyle(
            color: AppColors.primaryDark,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => _isBuy = true),
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  color: _isBuy
                                      ? AppColors.primaryDark
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  'Buy',
                                  style: TextStyle(
                                    color: _isBuy
                                        ? AppColors.white
                                        : AppColors.primaryDark,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => _isBuy = false),
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  color: !_isBuy
                                      ? AppColors.primaryDark
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  'Sell',
                                  style: TextStyle(
                                    color: !_isBuy
                                        ? AppColors.white
                                        : AppColors.primaryDark,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    _SelectorCard(
                      label: _isBuy ? 'Pay with' : 'Receive payout in',
                      value: 'EUR Wallet · €2,500.00',
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _coin,
                          isExpanded: true,
                          items: _coins
                              .map((c) =>
                                  DropdownMenuItem(value: c, child: Text(c)))
                              .toList(),
                          onChanged: (v) {
                            if (v != null) {
                              setState(() {
                                _coin = v;
                                _network = v.contains('BTC')
                                    ? 'Bitcoin network'
                                    : v.contains('SOL')
                                        ? 'Solana network'
                                        : 'Ethereum (ERC-20)';
                              });
                            }
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    _SelectorCard(label: 'Network', value: _network),
                    const SizedBox(height: 16),
                    Text(
                      _isBuy ? 'You pay' : 'You sell',
                      style: const TextStyle(
                        color: AppColors.primaryDark,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _amountController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        suffixText: _isBuy ? 'EUR' : 'BTC',
                        filled: true,
                        fillColor: AppColors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              const BorderSide(color: AppColors.divider),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: Column(
                        children: [
                          _RowItem(
                            _isBuy ? 'You receive' : 'Estimated payout',
                            _isBuy ? '0.00720588 BTC' : '€667.30',
                          ),
                          const SizedBox(height: 8),
                          const _RowItem(
                              'Indicative rate', '1 BTC = €68,000.00'),
                          const SizedBox(height: 8),
                          const _RowItem('Estimated fee', '€10.00'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              decoration: const BoxDecoration(
                color: AppColors.white,
                border: Border(top: BorderSide(color: AppColors.divider)),
              ),
              child: PrimaryButton(
                _isBuy ? 'Continue to Buy' : 'Continue to Sell',
                onPressed: () => Navigator.pushNamed(
                  context,
                  _isBuy
                      ? AppRoutes.cryptoReceivingWallet
                      : AppRoutes.cryptoSendDeposit,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CryptoReceivingWalletScreen extends StatefulWidget {
  const CryptoReceivingWalletScreen({super.key});

  @override
  State<CryptoReceivingWalletScreen> createState() =>
      _CryptoReceivingWalletScreenState();
}

class _CryptoReceivingWalletScreenState
    extends State<CryptoReceivingWalletScreen> {
  final _addressController = TextEditingController(
      text: 'bc1qxy2kgdygjrsqtzq2n0yrf2493p83kkfjhx0wlh');

  @override
  void dispose() {
    _addressController.dispose();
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
          'Receiving Wallet',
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
                'Receiving wallet address',
                style: TextStyle(
                  color: AppColors.primaryDark,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _addressController,
                decoration: InputDecoration(
                  hintText: 'Enter or paste BTC wallet address',
                  filled: true,
                  fillColor: AppColors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.divider),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const NoticeBanner(
                'Make sure the address matches the Bitcoin network. Transactions are generally irreversible.',
              ),
              const Spacer(),
              PrimaryButton(
                'Continue',
                onPressed: () => Navigator.pushNamed(
                    context, AppRoutes.cryptoReviewPurchase),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CryptoReviewPurchaseScreen extends StatelessWidget {
  const CryptoReviewPurchaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageGrey,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: const BackButton(color: AppColors.primaryDark),
        title: const Text(
          'Review Purchase',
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
                    _RowItem('Cryptocurrency', 'Bitcoin (BTC)'),
                    SizedBox(height: 10),
                    _RowItem('Network', 'Bitcoin network'),
                    SizedBox(height: 10),
                    _RowItem('Pay with', 'EUR Wallet'),
                    SizedBox(height: 10),
                    Divider(height: 1, color: AppColors.divider),
                    SizedBox(height: 10),
                    _RowItem('You pay', '€500.00'),
                    SizedBox(height: 10),
                    _RowItem('Estimated fee (included)', '€10.00'),
                    SizedBox(height: 10),
                    _RowItem('Estimated BTC to receive', '0.00720588 BTC'),
                  ],
                ),
              ),
              const Spacer(),
              PrimaryButton(
                'Confirm Purchase',
                onPressed: () => Navigator.pushNamed(
                    context, AppRoutes.cryptoPurchaseCompleted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CryptoPurchaseCompletedScreen extends StatelessWidget {
  const CryptoPurchaseCompletedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageGrey,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: const BackButton(color: AppColors.primaryDark),
        title: const Text(
          'Purchase Completed',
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
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  color: AppColors.success,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_rounded,
                    color: AppColors.white, size: 28),
              ),
              const SizedBox(height: 16),
              const Text(
                'Purchase completed',
                style: TextStyle(
                  color: AppColors.primaryDark,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                '0.00720588 BTC',
                style: TextStyle(
                  color: AppColors.primaryDark,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                'Back to Crypto',
                onPressed: () => Navigator.popUntil(
                  context,
                  (route) =>
                      route.settings.name == AppRoutes.cryptoHub ||
                      route.isFirst,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CryptoSendDepositScreen extends StatelessWidget {
  const CryptoSendDepositScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageGrey,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: const BackButton(color: AppColors.primaryDark),
        title: const Text(
          'Send Bitcoin',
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
                    _RowItem('Sale reference', 'FRM-SELL-0148'),
                    SizedBox(height: 10),
                    _RowItem('Amount to send', '0.01000000 BTC'),
                    SizedBox(height: 10),
                    _RowItem('Network', 'Bitcoin Network'),
                    SizedBox(height: 16),
                    Icon(Icons.qr_code_2_rounded,
                        size: 110, color: AppColors.primaryDark),
                    SizedBox(height: 8),
                    Text(
                      'bc1qxy2kgdygjrsqtzq2n0yrf2493p83kkfjhx0wlh',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.textGrey,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              const NoticeBanner('Time left to send: 09:58'),
              const Spacer(),
              PrimaryButton(
                "I've sent the Bitcoin",
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.cryptoReviewSale),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CryptoReviewSaleScreen extends StatelessWidget {
  const CryptoReviewSaleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageGrey,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: const BackButton(color: AppColors.primaryDark),
        title: const Text(
          'Review Sale',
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
                    _RowItem('You sell', '0.01000000 BTC'),
                    SizedBox(height: 10),
                    _RowItem('Network', 'Bitcoin Network'),
                    SizedBox(height: 10),
                    _RowItem('Receive payout in', 'EUR Wallet'),
                    SizedBox(height: 10),
                    Divider(height: 1, color: AppColors.divider),
                    SizedBox(height: 10),
                    _RowItem('Gross value', '€680.00'),
                    SizedBox(height: 10),
                    _RowItem('Fee deducted', '€12.70'),
                    SizedBox(height: 10),
                    _RowItem('Estimated payout', '€667.30'),
                  ],
                ),
              ),
              const Spacer(),
              PrimaryButton(
                'Confirm Sale',
                onPressed: () => Navigator.pushNamed(
                    context, AppRoutes.cryptoPurchaseCompleted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SelectorCard extends StatelessWidget {
  final String label;
  final String value;

  const _SelectorCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(color: AppColors.textGrey, fontSize: 13)),
          Text(value,
              style: const TextStyle(
                  color: AppColors.primaryDark,
                  fontSize: 13,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _RowItem extends StatelessWidget {
  final String label;
  final String value;

  const _RowItem(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: const TextStyle(color: AppColors.textGrey, fontSize: 13)),
        Text(value,
            style: const TextStyle(
                color: AppColors.primaryDark,
                fontSize: 13,
                fontWeight: FontWeight.w600)),
      ],
    );
  }
}
