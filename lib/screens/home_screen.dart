import 'package:flutter/material.dart';
import '../widgets/atm_card.dart';
import '../widgets/grid_menu_item.dart';
import '../widgets/transaction_item.dart';
import '../models/transaction.dart'; // model kamu

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  // Dummy Data Sementara
  final List<Transaction> transactions = [
  Transaction(
    id: "t1",
    title: "Gojek",
    date: DateTime(2025, 11, 10),
    amount: 25000,
    isExpense: true,
  ),
  Transaction(
    id: "t2",
    title: "Salary",
    date: DateTime(2025, 11, 1),
    amount: 5000000,
    isExpense: false,
  ),
];

  final List<Map<String, dynamic>> menuItems = [
    {"icon": Icons.add, "label": "Add"},
    {"icon": Icons.history, "label": "History"},
    {"icon": Icons.credit_card, "label": "Cards"},
    {"icon": Icons.person, "label": "Profile"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  "Welcome Back Nasywa 👋",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),

            
                AtmCard(
                  bankName: "BCA",
                  balance: 25000000,
                  cardNumber: "1234 5678 1234 5678",
                ),

                const SizedBox(height: 20),

                
                GridView.builder(
                  itemCount: menuItems.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    return GridMenuItem(
                      icon: menuItems[index]["icon"],
                      label: menuItems[index]["label"],
                    );
                  },
                ),

                const SizedBox(height: 20),

                const Text(
                  "Recent Transactions",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

              
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: transactions.length,
                  itemBuilder: (context, index) {
                    return TransactionItem(transaction: transactions[index]);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}