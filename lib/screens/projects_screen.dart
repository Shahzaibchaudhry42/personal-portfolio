import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../widgets/custom_card.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  Widget _buildProjectCard({
    required String name,
    required String techStack,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: CustomCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    name,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    techStack,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              description,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Projects'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _buildProjectCard(
              name: 'Speak-Easy',
              techStack: 'Flutter & ML',
              description: 'An advanced Sign Language Translation application designed to bridge communication barriers. Implements on-device ML model translation processing to map physical signs to vocal/textual language strings.',
            ),
            _buildProjectCard(
              name: 'Car Rental System',
              techStack: 'Dart & State Mgmt',
              description: 'A complete functional architecture facilitating smooth bookings, catalog checking, and automated cost management interfaces for local vehicle hire setups.',
            ),
            _buildProjectCard(
              name: 'Weather Application',
              techStack: 'Flutter & APIs',
              description: 'An interactive real-time atmospheric updates app pulling dynamic values from REST APIs and adjusting layout visual states depending on real-time climate contexts.',
            ),
          ],
        ),
      ),
    );
  }
}