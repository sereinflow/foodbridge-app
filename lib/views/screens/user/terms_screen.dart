import 'package:flutter/material.dart';
import 'package:food_bridge/utils/theme/colors.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.card,
        title: const Text('Terms & Services', style: TextStyle(fontWeight: FontWeight.bold)),
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppColors.warmGradient,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.gavel_rounded, color: Colors.white, size: 32),
                SizedBox(height: 8),
                Text('Terms of Service', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                SizedBox(height: 4),
                Text('Last updated: July 2025', style: TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _buildClause(
            number: '1',
            title: 'Acceptance of Terms',
            content: 'By creating an account and using FoodBridge, you agree to be bound by these Terms of Service and our Privacy Policy. If you do not agree, please do not use the application.',
          ),
          _buildClause(
            number: '2',
            title: 'User Accounts',
            content: 'You must provide accurate and complete information when registering. You are responsible for maintaining the confidentiality of your password. You must notify us immediately of any unauthorised use of your account.',
          ),
          _buildClause(
            number: '3',
            title: 'Food Listings',
            content: 'All food listings must be accurate, safe for consumption, and comply with local food safety regulations. FoodBridge reserves the right to remove listings that violate community standards without prior notice.',
          ),
          _buildClause(
            number: '4',
            title: 'Transactions & Payments',
            content: 'Resale transactions are conducted between buyers and sellers. FoodBridge acts as a marketplace platform and is not a party to any transaction. All payment disputes must be resolved between the involved parties. Prepaid refund requests are subject to admin review.',
          ),
          _buildClause(
            number: '5',
            title: 'Prohibited Activities',
            content: 'Users must not:\n• Post fraudulent, misleading, or expired food listings\n• Harass, threaten, or abuse other users\n• Attempt to manipulate the rating or review system\n• Use the platform for any illegal purposes',
          ),
          _buildClause(
            number: '6',
            title: 'Reviews & Ratings',
            content: 'Reviews must be honest, based on genuine experience, and free of offensive language. FoodBridge reserves the right to remove reviews that violate these guidelines.',
          ),
          _buildClause(
            number: '7',
            title: 'Limitation of Liability',
            content: 'FoodBridge is provided "as is" without warranties of any kind. We are not liable for any indirect, incidental, or consequential damages arising from your use of the platform.',
          ),
          _buildClause(
            number: '8',
            title: 'Changes to Terms',
            content: 'We reserve the right to modify these terms at any time. Continued use of the application after changes constitutes acceptance of the new terms.',
          ),
          _buildClause(
            number: '9',
            title: 'Contact',
            content: 'For any legal inquiries, please contact us at legal@foodbridge.app.',
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildClause({required String number, required String title, required String content}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: Text(number, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(content, style: const TextStyle(color: Colors.grey, fontSize: 13, height: 1.6)),
        ],
      ),
    );
  }
}
