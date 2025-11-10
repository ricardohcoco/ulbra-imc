import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BMIInfoScreen extends StatelessWidget {
  const BMIInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.surfaceColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.textPrimary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Categorias de IMC',
          style: AppTheme.heading2,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildCategoryCard(
              range: 'Menos de 18,5',
              description: 'Abaixo do peso',
              color: AppTheme.underweightColor,
            ),
            const SizedBox(height: 16),
            _buildCategoryCard(
              range: '18,5 a 24,9',
              description: 'Peso normal',
              color: AppTheme.normalColor,
            ),
            const SizedBox(height: 16),
            _buildCategoryCard(
              range: '25 a 29,9',
              description: 'Sobrepeso',
              color: AppTheme.overweightColor,
            ),
            const SizedBox(height: 16),
            _buildCategoryCard(
              range: '30 ou mais',
              description: 'Obesidade',
              color: AppTheme.obesityColor,
            ),
            const SizedBox(height: 32),
            
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.surfaceColor,
                border: Border.all(color: AppTheme.borderColor),
                boxShadow: AppTheme.subtleShadow,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline,
                    color: AppTheme.textSecondary,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'O IMC é uma medida aproximada e não leva em conta fatores como massa muscular, densidade óssea e distribuição de gordura.',
                      style: AppTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard({
    required String range,
    required String description,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        border: Border(
          left: BorderSide(color: color, width: 4),
          top: BorderSide(color: AppTheme.borderColor),
          right: BorderSide(color: AppTheme.borderColor),
          bottom: BorderSide(color: AppTheme.borderColor),
        ),
        boxShadow: AppTheme.subtleShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            range,
            style: AppTheme.heading3.copyWith(
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: AppTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
