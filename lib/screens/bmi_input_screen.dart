import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'bmi_result_screen.dart';
import 'bmi_info_screen.dart';
import '../utils/bmi_calculator.dart';
import '../theme/app_theme.dart';

class BMIInputScreen extends StatefulWidget {
  const BMIInputScreen({super.key});

  @override
  State<BMIInputScreen> createState() => _BMIInputScreenState();
}

class _BMIInputScreenState extends State<BMIInputScreen> {
  String _selectedGender = 'Masculino';
  String _weight = '80';
  String _height = '175';
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _weightController.text = _weight;
    _heightController.text = _height;
  }

  @override
  void dispose() {
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  void _calculateBMI() {
    final weight = double.tryParse(_weight);
    final height = double.tryParse(_height);

    if (weight == null || height == null || weight <= 0 || height <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Por favor, insira valores válidos para peso e altura.'),
          backgroundColor: AppTheme.obesityColor,
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BMIResultScreen(
          gender: _selectedGender,
          weight: weight,
          height: height,
        ),
      ),
    );
  }

  Color _getCategoryColor(double? bmi) {
    if (bmi == null) return AppTheme.textTertiary;
    if (bmi < 18.5) return AppTheme.underweightColor;
    if (bmi < 25) return AppTheme.normalColor;
    if (bmi < 30) return AppTheme.overweightColor;
    return AppTheme.obesityColor;
  }

  @override
  Widget build(BuildContext context) {
    final weight = double.tryParse(_weight);
    final height = double.tryParse(_height);
    double? previewBMI;
    if (weight != null && height != null && weight > 0 && height > 0) {
      try {
        previewBMI = BMICalculator.calculateBMI(weight, height);
      } catch (e) {
        previewBMI = null;
      }
    }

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
          'Calculadora de IMC',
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
            if (previewBMI != null) ...[
              _buildBMIPreviewCard(previewBMI),
              const SizedBox(height: 32),
            ],
            
            Text(
              'Gênero',
              style: AppTheme.heading3,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildGenderCard('Masculino', Icons.male),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildGenderCard('Feminino', Icons.female),
                ),
              ],
            ),
            const SizedBox(height: 32),
            
            Row(
              children: [
                Expanded(
                  child: _buildInputCard(
                    label: 'Peso',
                    unit: 'kg',
                    value: _weight,
                    icon: Icons.monitor_weight,
                    controller: _weightController,
                    onChanged: (value) {
                      setState(() {
                        _weight = value;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildInputCard(
                    label: 'Altura',
                    unit: 'cm',
                    value: _height,
                    icon: Icons.height,
                    controller: _heightController,
                    onChanged: (value) {
                      setState(() {
                        _height = value;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
            
            _buildCalculateButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildBMIPreviewCard(double bmi) {
    final category = BMICalculator.getCategory(bmi);
    final color = _getCategoryColor(bmi);
    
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
            'Pré-visualização',
            style: AppTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                bmi.toStringAsFixed(1),
                style: AppTheme.heading1.copyWith(
                  color: color,
                  fontSize: 36,
                ),
              ),
              const SizedBox(width: 12),
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  category,
                  style: AppTheme.bodyLarge.copyWith(
                    color: color,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGenderCard(String gender, IconData icon) {
    final isSelected = _selectedGender == gender;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedGender = gender;
        });
        HapticFeedback.lightImpact();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryColor : AppTheme.surfaceColor,
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : AppTheme.borderColor,
            width: 1,
          ),
          boxShadow: isSelected ? AppTheme.subtleShadow : null,
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 32,
              color: isSelected ? Colors.white : AppTheme.textSecondary,
            ),
            const SizedBox(height: 8),
            Text(
              gender,
              style: AppTheme.bodyMedium.copyWith(
                color: isSelected ? Colors.white : AppTheme.textPrimary,
                fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputCard({
    required String label,
    required String unit,
    required String value,
    required IconData icon,
    required TextEditingController controller,
    required ValueChanged<String> onChanged,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          HapticFeedback.mediumImpact();
          _showNumberInputDialog(label, value, controller, onChanged);
        },
        child: Container(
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
                    style: AppTheme.bodyMedium,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Text(
                      value,
                      style: AppTheme.heading2.copyWith(
                        fontSize: 28,
                      ),
                    ),
                  ),
                  Text(
                    unit,
                    style: AppTheme.bodyMedium,
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.edit,
                    color: AppTheme.textTertiary,
                    size: 16,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalculateButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: _calculateBMI,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24),
        ),
        child: Text(
          'Calcular IMC',
          style: AppTheme.heading3.copyWith(
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  void _showNumberInputDialog(
    String label,
    String currentValue,
    TextEditingController controller,
    ValueChanged<String> onChanged,
  ) {
    final fieldController = TextEditingController(text: currentValue);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          label,
          style: AppTheme.heading3,
        ),
        content: TextField(
          controller: fieldController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
          ],
          autofocus: true,
          style: AppTheme.heading2.copyWith(fontSize: 20),
          decoration: InputDecoration(
            hintText: 'Digite o valor',
            border: const OutlineInputBorder(),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
          onSubmitted: (value) {
            if (value.trim().isNotEmpty) {
              controller.text = value.trim();
              onChanged(value.trim());
              Navigator.pop(context);
            }
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancelar',
              style: AppTheme.bodyMedium.copyWith(color: AppTheme.textSecondary),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              final newValue = fieldController.text.trim();
              if (newValue.isNotEmpty) {
                controller.text = newValue;
                onChanged(newValue);
                Navigator.pop(context);
                HapticFeedback.lightImpact();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.white,
            ),
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
    
    Future.delayed(const Duration(milliseconds: 100), () {
      fieldController.selection = TextSelection(
        baseOffset: 0,
        extentOffset: fieldController.text.length,
      );
    });
  }
}
