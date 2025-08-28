import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../widgets/custom_button.dart';
import 'results_screen.dart';

class ManualScreen extends StatefulWidget {
  const ManualScreen({super.key});

  @override
  State<ManualScreen> createState() => _ManualScreenState();
}

class _ManualScreenState extends State<ManualScreen> {
  final _formKey = GlobalKey<FormState>();
  final _externalNumberController = TextEditingController();
  final _internalNumberController = TextEditingController();
  
  String _queryType = 'Saldo';
  int _numberOfDays = 30;
  String _queryLevel = 'Básico';
  
  final List<String> _queryTypes = ['Saldo', 'Estado de Cuenta', 'Transacciones'];
  final List<int> _dayOptions = [7, 15, 30, 60, 90];
  final List<String> _queryLevels = ['Básico', 'Detallado', 'Completo'];

  @override
  void dispose() {
    _externalNumberController.dispose();
    _internalNumberController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final cardNumber = _externalNumberController.text;

      // Simulate loading
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(
          child: CircularProgressIndicator(),
        ),
      );
      
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          Navigator.pop(context); // Close loading dialog
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => ResultsScreen(cardNumber: cardNumber),
            ),
          );
        }
        Fluttertoast.showToast(
          msg: AppStrings.consultSuccess,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.success,
          textColor: Colors.white,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.manualTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // External Number
              const Text(
                AppStrings.externalNumber,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _externalNumberController,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(20),
                ],
                decoration: const InputDecoration(
                  hintText: AppStrings.externalNumberHint,
                  prefixIcon: Icon(Icons.credit_card),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Este campo es requerido';
                  }
                  if (value.length < 8 || value.length > 20) {
                    return 'Debe tener entre 8 y 20 dígitos';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              
              // Internal Number
              const Text(
                AppStrings.internalNumber,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _internalNumberController,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.numbers),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Este campo es requerido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              
              // Query Type
              const Text(
                AppStrings.queryType,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _queryType,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                ),
                items: _queryTypes.map((type) {
                  return DropdownMenuItem(
                    value: type,
                    child: Text(type),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _queryType = value!;
                  });
                },
              ),
              const SizedBox(height: 24),
              
              // Number of Days
              const Text(
                AppStrings.numberOfDays,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<int>(
                value: _numberOfDays,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.calendar_today),
                ),
                items: _dayOptions.map((days) {
                  return DropdownMenuItem(
                    value: days,
                    child: Text('$days días'),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _numberOfDays = value!;
                  });
                },
              ),
              const SizedBox(height: 24),
              
              // Query Level
              const Text(
                AppStrings.queryLevel,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _queryLevel,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.layers),
                ),
                items: _queryLevels.map((level) {
                  return DropdownMenuItem(
                    value: level,
                    child: Text(level),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _queryLevel = value!;
                  });
                },
              ),
              const SizedBox(height: 48),
              
              // Submit Button
              CustomButton(
                text: AppStrings.consult,
                onPressed: _submitForm,
                isPrimary: true,
                icon: Icons.search,
                fullWidth: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}