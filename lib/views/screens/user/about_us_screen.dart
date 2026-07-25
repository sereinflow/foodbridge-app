import 'package:flutter/material.dart';
import 'package:food_bridge/utils/theme/colors.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.card,
        title: const Text('About Us', style: TextStyle(fontWeight: FontWeight.bold)),
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Hero Banner
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: AppColors.warmGradient,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              children: [
                Icon(Icons.volunteer_activism_rounded, color: Colors.white, size: 48),
                SizedBox(height: 12),
                Text(
                  'FoodBridge',
                  style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 6),
                Text(
                  'Connecting Surplus Food with Hungry Hearts',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          _buildSection(
            icon: Icons.info_outline,
            title: 'Our Mission',
            content:
                'FoodBridge was built to tackle two of humanity\'s most urgent problems: food waste and hunger. Every day, millions of kilograms of perfectly edible food are thrown away while millions of people go to bed hungry. FoodBridge bridges that gap — one meal at a time.',
          ),

          _buildSection(
            icon: Icons.groups_outlined,
            title: 'Who We Serve',
            content:
                'We connect four groups of people:\n\n'
                '• Donors — individuals and businesses with surplus food\n'
                '• Volunteers — people who collect and deliver donated food\n'
                '• NGOs — organisations running food drives and relief camps\n'
                '• Buyers — people who purchase food at affordable resale prices',
          ),

          _buildSection(
            icon: Icons.security_outlined,
            title: 'Safety & Trust',
            content:
                'All listings pass through an admin verification layer. Users can report suspicious listings or behaviour. Our built-in review and rating system ensures accountability for every transaction.',
          ),

          _buildSection(
            icon: Icons.code_outlined,
            title: 'Technology',
            content:
                'FoodBridge is built using Flutter and powered by Firebase — providing real-time data sync, secure authentication, and scalable cloud storage. All payments are processed securely with support for COD, Card, bKash, Nagad, and Bank Transfer.',
          ),

          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _Stat(label: 'Version', value: '1.0.0'),
                _Divider(),
                _Stat(label: 'Platform', value: 'Flutter'),
                _Divider(),
                _Stat(label: 'Backend', value: 'Firebase'),
              ],
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildSection({required IconData icon, required String title, required String content}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: AppColors.primary, size: 18),
              ),
              const SizedBox(width: 10),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            ],
          ),
          const SizedBox(height: 10),
          Text(content, style: const TextStyle(color: Colors.grey, fontSize: 13, height: 1.6)),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;
  const _Stat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.primary)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Container(height: 32, width: 1, color: Colors.grey.shade200);
  }
}
