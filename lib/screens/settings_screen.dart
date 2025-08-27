import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _saveLastDigits = false;
  bool _ocrPreference = true;
  bool _vibration = true;
  String _language = 'es';
  
  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _saveLastDigits = prefs.getBool('save_last_digits') ?? false;
      _ocrPreference = prefs.getBool('ocr_preference') ?? true;
      _vibration = prefs.getBool('vibration') ?? true;
      _language = prefs.getString('language') ?? 'es';
    });
  }

  Future<void> _saveSetting(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is String) {
      await prefs.setString(key, value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.settingsTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Privacy Settings
          _buildSectionHeader('Privacidad'),
          Card(
            child: SwitchListTile(
              title: const Text(AppStrings.saveLastDigits),
              subtitle: const Text('Guardar solo los últimos 4 dígitos para consultas futuras'),
              value: _saveLastDigits,
              activeColor: AppColors.primary,
              onChanged: (value) {
                setState(() {
                  _saveLastDigits = value;
                });
                _saveSetting('save_last_digits', value);
              },
            ),
          ),
          const SizedBox(height: 24),
          
          // Scan Settings
          _buildSectionHeader('Escaneo'),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('OCR por defecto'),
                  subtitle: const Text('Usar reconocimiento óptico de caracteres como método predeterminado'),
                  value: _ocrPreference,
                  activeColor: AppColors.primary,
                  onChanged: (value) {
                    setState(() {
                      _ocrPreference = value;
                    });
                    _saveSetting('ocr_preference', value);
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text(AppStrings.vibration),
                  subtitle: const Text('Activar vibración para retroalimentación táctil'),
                  value: _vibration,
                  activeColor: AppColors.primary,
                  onChanged: (value) {
                    setState(() {
                      _vibration = value;
                    });
                    _saveSetting('vibration', value);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          
          // Language Settings
          _buildSectionHeader('Idioma'),
          Card(
            child: ListTile(
              title: const Text(AppStrings.language),
              subtitle: Text(_language == 'es' ? 'Español' : 'English'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: _showLanguageDialog,
            ),
          ),
          const SizedBox(height: 24),
          
          // App Info
          _buildSectionHeader('Información'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: const Text('Versión'),
                  subtitle: const Text('1.0.0'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.privacy_tip_outlined),
                  title: const Text('Política de Privacidad'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // Navigate to privacy policy
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.help_outline),
                  title: const Text('Ayuda y Soporte'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // Navigate to help
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          
          // Footer
          const Center(
            child: Text(
              'TransSaldo v1.0.0\n© 2024 Transcaribe',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.primary,
        ),
      ),
    );
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Seleccionar Idioma'),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('Español'),
              value: 'es',
              groupValue: _language,
              activeColor: AppColors.primary,
              onChanged: (value) {
                setState(() {
                  _language = value!;
                });
                _saveSetting('language', value!);
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: const Text('English'),
              value: 'en',
              groupValue: _language,
              activeColor: AppColors.primary,
              onChanged: (value) {
                setState(() {
                  _language = value!;
                });
                _saveSetting('language', value!);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}