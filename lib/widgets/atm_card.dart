import 'package:flutter/material.dart';

class AtmCard extends StatelessWidget {
  final String bankName;
  final double balance;
  final String cardNumber;

  const AtmCard({
    super.key,
    required this.bankName,
    required this.balance,
    required this.cardNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blueAccent,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            bankName,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Balance: Rp${balance.toStringAsFixed(0)}",
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            cardNumber,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white,
              letterSpacing: 3,
            ),
          ),
        ],
      ),
    );
  }
}