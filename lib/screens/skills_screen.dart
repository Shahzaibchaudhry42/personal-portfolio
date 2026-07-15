import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../widgets/custom_card.dart';
import '../widgets/skill_badge.dart';

class SkillsScreen extends StatelessWidget {
  const SkillsScreen({super.key});

  Widget _buildSkillSection(String title, List<String> skills) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.accent,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: skills.map((skill) => SkillBadge(label: skill)).toList(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Skills'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            CustomCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSkillSection('Programming Languages', [
                    'Dart',
                    'C++',
                    'Java',
                    'JavaScript',
                    'Python',
                  ]),
                  const SizedBox(height: 24),
                  _buildSkillSection('Frameworks', [
                    'Flutter',
                    'React',
                  ]),
                  const SizedBox(height: 24),
                  _buildSkillSection('Tools', [
                    'Git',
                    'GitHub',
                    'VS Code',
                    'Android Studio',
                    'Airtable',
                  ]),
                  const SizedBox(height: 24),
                  _buildSkillSection('Technologies', [
                    'Firebase',
                    'REST APIs',
                    'State Management (Provider/Bloc)',
                    'Responsive Layout Designs',
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}