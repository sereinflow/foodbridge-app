import 'package:flutter/material.dart';
import 'package:food_bridge/utils/theme/colors.dart';

class HelpFaqScreen extends StatelessWidget {
  const HelpFaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final faqs = [
      _Faq(
        q: 'How do I post a food donation?',
        a: 'Tap the "+" button on the home screen, fill in the food details, select "Free / Donation" as the type, and publish your listing.',
      ),
      _Faq(
        q: 'How do I buy resale food?',
        a: 'Browse the Explore tab, tap any listing marked "Sale", then tap "Buy Now" to proceed to the checkout screen where you can choose your payment method.',
      ),
      _Faq(
        q: 'How do I track my orders?',
        a: 'Go to Profile → My Orders to see all your active and past resale purchases along with their current status.',
      ),
      _Faq(
        q: 'Can I cancel an order?',
        a: 'Yes. From My Orders, you can cancel an order if its status is still "Processing" or "Pending Payment". Prepaid orders will trigger a refund request automatically.',
      ),
      _Faq(
        q: 'How are ratings calculated?',
        a: 'After a completed transaction, both parties can leave a 1–5 star review. Your profile rating is the average of all reviews you have received.',
      ),
      _Faq(
        q: 'What payment methods are supported?',
        a: 'Cash on Delivery (COD), Credit/Debit Card, Bank Transfer, bKash, and Nagad.',
      ),
      _Faq(
        q: 'How do I report a listing or user?',
        a: 'Open the food post details screen, scroll to the bottom and tap "Report Listing". Fill in the reason and submit.',
      ),
      _Faq(
        q: 'How do I contact support?',
        a: 'Email us at support@foodbridge.app or use the in-app chat to reach a team member.',
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.card,
        title: const Text('Help & FAQ', style: TextStyle(fontWeight: FontWeight.bold)),
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header Banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppColors.warmGradient,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.help_outline_rounded, color: Colors.white, size: 32),
                SizedBox(height: 8),
                Text(
                  'How can we help?',
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  'Find answers to common questions below.',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ...faqs.map((faq) => _buildFaqTile(faq)),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.email_outlined, color: AppColors.primary),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Still need help?', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('support@foodbridge.app', style: TextStyle(color: AppColors.primary, fontSize: 13)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildFaqTile(_Faq faq) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: ExpansionTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        collapsedShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.question_mark_rounded, color: AppColors.primary, size: 16),
        ),
        title: Text(faq.q, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(faq.a, style: const TextStyle(color: Colors.grey, fontSize: 13, height: 1.5)),
          ),
        ],
      ),
    );
  }
}

class _Faq {
  final String q;
  final String a;
  const _Faq({required this.q, required this.a});
}
