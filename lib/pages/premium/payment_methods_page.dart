import 'package:flutter/material.dart';
import '../../AppStyle.dart';

class PaymentMethodsPage extends StatefulWidget {
  const PaymentMethodsPage({super.key});

  @override
  State<PaymentMethodsPage> createState() => _PaymentMethodsPageState();
}

class _PaymentMethodsPageState extends State<PaymentMethodsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: TColor.bg,
        elevation: 0,
        title: const Text("Payment Methods"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildPaymentItem("Visa", "**** **** **** 4512", Icons.credit_card, Colors.blue),
          _buildPaymentItem("Mastercard", "**** **** **** 8821", Icons.credit_card, Colors.orange),
          _buildPaymentItem("PayPal", "alex.johnson@email.com", Icons.account_balance_wallet, Colors.indigo),
          _buildPaymentItem("Apple Pay", "Enabled", Icons.apple, Colors.white),
          const SizedBox(height: 30),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add),
            label: const Text("ADD NEW METHOD"),
            style: OutlinedButton.styleFrom(
              foregroundColor: TColor.primary,
              side: BorderSide(color: TColor.primary),
              padding: const EdgeInsets.all(15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentItem(String title, String sub, IconData icon, Color iconColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: TColor.primaryText.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 30),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: TColor.primaryText, fontSize: 16, fontWeight: FontWeight.bold)),
                Text(sub, style: TextStyle(color: TColor.primaryText80, fontSize: 14)),
              ],
            ),
          ),
          const Icon(Icons.check_circle, color: Colors.green, size: 20),
        ],
      ),
    );
  }
}
