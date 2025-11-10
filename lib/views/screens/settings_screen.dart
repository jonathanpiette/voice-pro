import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/settings_viewmodel.dart';
import '../../models/voice_range.dart';

/// Screen for app settings and preferences
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Consumer<SettingsViewModel>(
        builder: (context, viewModel, child) {
          return ListView(
            children: [
              // Voice Range Section
              _buildSectionHeader(context, 'Voice Range'),
              ListTile(
                title: const Text('Voice Type'),
                subtitle: Text(viewModel.voiceRange.name),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _showVoiceRangePicker(context, viewModel),
              ),
              const Divider(),

              // Audio Settings Section
              _buildSectionHeader(context, 'Audio Settings'),
              ListTile(
                title: const Text('Default Volume'),
                subtitle: Text(viewModel.getVolumePercentage()),
                trailing: SizedBox(
                  width: 200,
                  child: Slider(
                    value: viewModel.defaultVolume,
                    min: 0.0,
                    max: 1.0,
                    divisions: 100,
                    label: viewModel.getVolumePercentage(),
                    onChanged: (value) => viewModel.setDefaultVolume(value),
                  ),
                ),
              ),
              ListTile(
                title: const Text('Default Tempo'),
                subtitle: Text(viewModel.getTempoPercentage()),
                trailing: SizedBox(
                  width: 200,
                  child: Slider(
                    value: viewModel.defaultTempo,
                    min: 0.5,
                    max: 2.0,
                    divisions: 30,
                    label: viewModel.getTempoPercentage(),
                    onChanged: (value) => viewModel.setDefaultTempo(value),
                  ),
                ),
              ),
              const Divider(),

              // Display Settings Section
              _buildSectionHeader(context, 'Display'),
              ListTile(
                title: const Text('Theme'),
                subtitle: Text(_getThemeModeLabel(viewModel.themeMode)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _showThemePicker(context, viewModel),
              ),
              SwitchListTile(
                title: const Text('Show Virtual Keyboard'),
                subtitle: const Text('Display piano keyboard during exercises'),
                value: viewModel.showKeyboard,
                onChanged: (value) => viewModel.setShowKeyboard(value),
              ),
              const Divider(),

              // Flow Settings Section
              _buildSectionHeader(context, 'Flow Settings'),
              SwitchListTile(
                title: const Text('Auto-advance Exercises'),
                subtitle:
                    const Text('Automatically start next exercise in flows'),
                value: viewModel.autoAdvanceFlow,
                onChanged: (value) => viewModel.setAutoAdvanceFlow(value),
              ),
              const Divider(),

              // About Section
              _buildSectionHeader(context, 'About'),
              const ListTile(
                title: Text('Version'),
                subtitle: Text('1.0.0+1'),
              ),
              ListTile(
                title: const Text('Reset All Settings'),
                trailing: const Icon(Icons.refresh),
                onTap: () => _confirmReset(context, viewModel),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).primaryColor,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  void _showVoiceRangePicker(
      BuildContext context, SettingsViewModel viewModel) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Voice Range'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: VoiceRange.predefinedRanges.length,
            itemBuilder: (context, index) {
              final range = VoiceRange.predefinedRanges[index];
              final isSelected = range.type == viewModel.voiceRange.type;

              return ListTile(
                title: Text(range.name),
                subtitle:
                    Text('Transpose: ${range.transposeOffset >= 0 ? '+' : ''}${range.transposeOffset} semitones'),
                trailing: isSelected ? const Icon(Icons.check) : null,
                selected: isSelected,
                onTap: () {
                  viewModel.setVoiceRange(range);
                  Navigator.of(context).pop();
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _showThemePicker(BuildContext context, SettingsViewModel viewModel) {
    final themes = ['light', 'dark', 'system'];
    final currentTheme = viewModel.themeMode;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Theme'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: themes.map((theme) {
            final isSelected = theme == currentTheme;
            return ListTile(
              title: Text(_getThemeModeLabel(theme)),
              trailing: isSelected ? const Icon(Icons.check) : null,
              selected: isSelected,
              onTap: () {
                viewModel.setThemeMode(theme);
                Navigator.of(context).pop();
              },
            );
          }).toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  String _getThemeModeLabel(String mode) {
    switch (mode) {
      case 'light':
        return 'Light';
      case 'dark':
        return 'Dark';
      case 'system':
        return 'System Default';
      default:
        return mode;
    }
  }

  void _confirmReset(BuildContext context, SettingsViewModel viewModel) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Settings'),
        content: const Text(
            'Are you sure you want to reset all settings to their defaults?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              viewModel.resetAllSettings();
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Settings reset to defaults')),
              );
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }
}
