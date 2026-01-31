import 'package:flutter/material.dart';
import 'dashboard_card.dart';

class DashboardGrid extends StatelessWidget {
  const DashboardGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      children: const [
        DashboardCard(
          title: 'Text Analyzer',
          icon: Icons.text_fields,
          route: '/analyzer-text',
        ),
        DashboardCard(
          title: 'Image Analyzer',
          icon: Icons.image,
          route: '/analyzer-image',
        ),
        DashboardCard(
          title: 'QR Analyzer',
          icon: Icons.qr_code,
          route: '/analyzer-qr',
        ),
        DashboardCard(
          title: 'History',
          icon: Icons.history,
          route: '/history',
        ),
      ],
    );
  }
}
