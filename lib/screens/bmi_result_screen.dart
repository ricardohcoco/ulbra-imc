import 'package:flutter/material.dart';
import '../utils/bmi_calculator.dart';
import 'bmi_info_screen.dart';
import '../theme/app_theme.dart';

class BMIResultScreen extends StatelessWidget {
  final String gender;
  final double weight;
  final double height;

  const BMIResultScreen({
    super.key,
    required this.gender,
    required this.weight,
    required this.height,
  });

  Color _getCategoryColor(double bmi) {
    if (bmi < 18.5) return AppTheme.underweightColor;
    if (bmi < 25) return AppTheme.normalColor;
    if (bmi < 30) return AppTheme.overweightColor;
    return AppTheme.obesityColor;
  }

  @override
  Widget build(BuildContext context) {
    final bmi = BMICalculator.calculateBMI(weight, height);
    final category = BMICalculator.getCategory(bmi);
    final categoryColor = _getCategoryColor(bmi);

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
          'Resultado',
          style: AppTheme.heading2,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: AppTheme.textPrimary),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const BMIInfoScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: categoryColor.withOpacity(0.1),
                border: Border.all(color: categoryColor, width: 2),
              ),
              child: Column(
                children: [
                  Text(
                    'Seu IMC',
                    style: AppTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    bmi.toStringAsFixed(1),
                    style: AppTheme.heading1.copyWith(
                      fontSize: 56,
                      color: categoryColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    category,
                    style: AppTheme.heading3.copyWith(
                      color: categoryColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            Row(
              children: [
                Expanded(
                  child: _buildInfoCard(
                    label: 'Peso',
                    value: '${weight.toStringAsFixed(0)} kg',
                    icon: Icons.monitor_weight,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildInfoCard(
                    label: 'Altura',
                    value: '${height.toStringAsFixed(0)} cm',
                    icon: Icons.height,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            _buildInfoCard(
              label: 'Gênero',
              value: gender,
              icon: gender == 'Masculino' ? Icons.male : Icons.female,
            ),
            const SizedBox(height: 32),
            
            _buildBMIScale(bmi),
            const SizedBox(height: 32),
            
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: AppTheme.primaryColor, width: 1),
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                ),
                child: Text(
                  'Calcular novamente',
                  style: AppTheme.heading3.copyWith(
                    color: AppTheme.primaryColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        border: Border.all(color: AppTheme.borderColor),
        boxShadow: AppTheme.subtleShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppTheme.textSecondary, size: 18),
              const SizedBox(width: 8),
              Text(
                label,
                style: AppTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: AppTheme.heading3,
          ),
        ],
      ),
    );
  }

  Widget _buildBMIScale(double bmi) {
    return Builder(
      builder: (context) {
        final width = MediaQuery.of(context).size.width - 96;
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppTheme.surfaceColor,
            border: Border.all(color: AppTheme.borderColor),
            boxShadow: AppTheme.subtleShadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Escala de IMC',
                style: AppTheme.heading3,
              ),
              const SizedBox(height: 24),
              _buildScaleSegment('Abaixo do peso', 0, 18.5, AppTheme.underweightColor, bmi, width),
              const SizedBox(height: 16),
              _buildScaleSegment('Normal', 18.5, 25, AppTheme.normalColor, bmi, width),
              const SizedBox(height: 16),
              _buildScaleSegment('Sobrepeso', 25, 30, AppTheme.overweightColor, bmi, width),
              const SizedBox(height: 16),
              _buildScaleSegment('Obesidade', 30, 50, AppTheme.obesityColor, bmi, width),
            ],
          ),
        );
      },
    );
  }

  Widget _buildScaleSegment(String label, double min, double max, Color color, double currentBMI, double width) {
    final isInRange = currentBMI >= min && currentBMI < max;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: AppTheme.bodyMedium.copyWith(
                fontWeight: isInRange ? FontWeight.w600 : FontWeight.normal,
                color: isInRange ? color : AppTheme.textSecondary,
              ),
            ),
            Text(
              '$min - ${max.toStringAsFixed(1)}',
              style: AppTheme.bodySmall,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          height: 4,
          color: color.withOpacity(0.2),
          child: isInRange
              ? Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: width * 0.3,
                    height: 4,
                    color: color,
                  ),
                )
              : null,
        ),
      ],
    );
  }
}
