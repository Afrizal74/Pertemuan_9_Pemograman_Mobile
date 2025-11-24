import 'package:flutter/material.dart';
import '../utils/constants.dart';

class StatisticsCard extends StatelessWidget {
  final int totalItems;
  final int purchasedItems;
  final int unpurchasedItems;

  const StatisticsCard({
    super.key,
    required this.totalItems,
    required this.purchasedItems,
    required this.unpurchasedItems,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('Total', totalItems.toString(), Icons.shopping_cart),
          _buildDivider(),
          _buildStatItem(
            'Belum',
            unpurchasedItems.toString(),
            Icons.pending_outlined,
          ),
          _buildDivider(),
          _buildStatItem(
            'Selesai',
            purchasedItems.toString(),
            Icons.check_circle_outline,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 28),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(height: 50, width: 1, color: Colors.white30);
  }
}
