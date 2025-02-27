import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  final Function(bool) changeThemeMode;

  const SettingsScreen({
    super.key,
    required this.changeThemeMode,
  });

  static const routeName = '/settings';

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () {
        // Dismiss keyboard if it's open
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.surfaceContainerHigh,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            'Settings',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
          ),
          centerTitle: true,
          elevation: 0,
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                _buildSettingOption(
                  context,
                  label: 'Sound',
                  widget: Slider(
                    value: 0.5,
                    min: 0,
                    max: 1,
                    onChanged: (value) {},
                  ),
                ),
                _buildSettingSwitch(
                  context,
                  label: 'Music',
                  value: true,
                  onChanged: (value) {},
                ),
                _buildSettingSwitch(
                  context,
                  label: 'Dark Mode',
                  value: isDarkMode,
                  onChanged: (value) {
                    widget.changeThemeMode(!value);
                  },
                ),
                _buildSettingSwitch(
                  context,
                  label: 'Vibration',
                  value: false,
                  onChanged: (value) {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSettingOption(BuildContext context,
      {required String label, required Widget widget}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
        ),
        widget,
      ],
    );
  }

  Widget _buildSettingSwitch(BuildContext context,
      {required String label,
      required bool value,
      required ValueChanged<bool> onChanged}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
        ),
        Switch.adaptive(
          value: value,
          onChanged: onChanged,
          activeColor: Theme.of(context).primaryColor,
          activeTrackColor: Theme.of(context).colorScheme.secondary,
          inactiveTrackColor: Theme.of(context).colorScheme.secondary,
          inactiveThumbColor: Theme.of(context).disabledColor,
        ),
      ],
    );
  }
}
