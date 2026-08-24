import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _darkMode = false;
  Color _themeColor = AppColors.primary;

  bool _studyReminder = true;
  bool _assignmentReminder = true;
  bool _examReminder = true;
  bool _breakReminder = true;
  bool _waterReminder = true;

  bool _appLock = true;
  bool _fingerprintLogin = true;
  bool _faceIdLogin = true;
  bool _autoSave = true;

  String _fontSize = 'Medium';
  String _studySessionDuration = '50 min';
  String _dailyStudyGoal = '3 hrs';
  String _weekStartsOn = 'Monday';
  String _defaultNotesFolder = 'My Notes';
  bool _cloudBackupOn = true;
  bool _twoFactorEnabled = false;

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  void _showPicker({
    required String title,
    required List<String> options,
    required String currentValue,
    required ValueChanged<String> onSelected,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style:
                    const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            ...options.map(
              (option) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(option, style: const TextStyle(fontSize: 13)),
                trailing: option == currentValue
                    ? const Icon(Icons.check_circle_rounded,
                        color: AppColors.primary, size: 20)
                    : null,
                onTap: () {
                  onSelected(option);
                  Navigator.of(context).pop();
                },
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
      appBar: AppBar(title: const Text('Settings')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.pastelLavender,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Customize StudyMate',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w700)),
                    SizedBox(height: 4),
                    Text('Make it yours 💜',
                        style: TextStyle(
                            fontSize: 12, color: AppColors.textSecondary)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _sectionCard(
                title: 'Account',
                children: [
                  _navRow(Icons.person_outline_rounded, 'Edit Profile',
                      onTap: () => _showSnack(
                          'Edit Profile needs a backend — not wired in this UI prototype.')),
                  _navRow(Icons.lock_outline_rounded, 'Change Password',
                      onTap: () => _showSnack(
                          'Change Password needs a backend — not wired in this UI prototype.')),
                  _navRow(Icons.shield_outlined, 'Account Security',
                      onTap: () => _showSnack(
                          'Account Security needs a backend — not wired in this UI prototype.')),
                ],
              ),
              const SizedBox(height: 16),
              _sectionCard(
                title: 'Appearance',
                children: [
                  _switchRow(
                    icon: Icons.dark_mode_outlined,
                    label: 'Dark Mode',
                    value: _darkMode,
                    onChanged: (v) => setState(() => _darkMode = v),
                  ),
                  _themeColorRow(),
                  _navRow(
                    Icons.text_fields_rounded,
                    'Font Size',
                    trailing: _fontSize,
                    onTap: () => _showPicker(
                      title: 'Font Size',
                      options: const ['Small', 'Medium', 'Large'],
                      currentValue: _fontSize,
                      onSelected: (v) => setState(() => _fontSize = v),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _sectionCard(
                title: 'Notifications',
                children: [
                  _switchRow(
                      icon: Icons.menu_book_rounded,
                      label: 'Study Reminder',
                      value: _studyReminder,
                      onChanged: (v) => setState(() => _studyReminder = v)),
                  _switchRow(
                      icon: Icons.assignment_outlined,
                      label: 'Assignment Reminder',
                      value: _assignmentReminder,
                      onChanged: (v) =>
                          setState(() => _assignmentReminder = v)),
                  _switchRow(
                      icon: Icons.school_outlined,
                      label: 'Exam Reminder',
                      value: _examReminder,
                      onChanged: (v) => setState(() => _examReminder = v)),
                  _switchRow(
                      icon: Icons.coffee_outlined,
                      label: 'Break Reminder',
                      value: _breakReminder,
                      onChanged: (v) => setState(() => _breakReminder = v)),
                  _switchRow(
                      icon: Icons.water_drop_outlined,
                      label: 'Water Reminder',
                      value: _waterReminder,
                      onChanged: (v) => setState(() => _waterReminder = v)),
                ],
              ),
              const SizedBox(height: 16),
              _sectionCard(
                title: 'Study Preferences',
                children: [
                  _navRow(
                    Icons.timer_outlined,
                    'Study Session Duration',
                    trailing: _studySessionDuration,
                    onTap: () => _showPicker(
                      title: 'Study Session Duration',
                      options: const ['25 min', '50 min', '60 min', '90 min'],
                      currentValue: _studySessionDuration,
                      onSelected: (v) =>
                          setState(() => _studySessionDuration = v),
                    ),
                  ),
                  _navRow(
                    Icons.flag_outlined,
                    'Daily Study Goal',
                    trailing: _dailyStudyGoal,
                    onTap: () => _showPicker(
                      title: 'Daily Study Goal',
                      options: const [
                        '1 hr',
                        '2 hrs',
                        '3 hrs',
                        '4 hrs',
                        '5 hrs'
                      ],
                      currentValue: _dailyStudyGoal,
                      onSelected: (v) => setState(() => _dailyStudyGoal = v),
                    ),
                  ),
                  _navRow(
                    Icons.calendar_today_outlined,
                    'Week Starts On',
                    trailing: _weekStartsOn,
                    onTap: () => _showPicker(
                      title: 'Week Starts On',
                      options: const ['Sunday', 'Monday'],
                      currentValue: _weekStartsOn,
                      onSelected: (v) => setState(() => _weekStartsOn = v),
                    ),
                  ),
                  _navRow(
                    Icons.folder_outlined,
                    'Default Notes Folder',
                    trailing: _defaultNotesFolder,
                    onTap: () => _showPicker(
                      title: 'Default Notes Folder',
                      options: const [
                        'My Notes',
                        'DBMS',
                        'Mobile App Dev',
                        'Operating Systems',
                        'Data Structures',
                        'Personal Notes'
                      ],
                      currentValue: _defaultNotesFolder,
                      onSelected: (v) =>
                          setState(() => _defaultNotesFolder = v),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _sectionCard(
                title: 'Storage & Backup',
                children: [
                  _navRow(
                    Icons.cloud_outlined,
                    'Cloud Backup',
                    trailing: _cloudBackupOn ? 'On' : 'Off',
                    onTap: () {
                      setState(() => _cloudBackupOn = !_cloudBackupOn);
                      _showSnack(_cloudBackupOn
                          ? 'Cloud Backup turned on'
                          : 'Cloud Backup turned off');
                    },
                  ),
                  _switchRow(
                      icon: Icons.save_outlined,
                      label: 'Auto Save',
                      value: _autoSave,
                      onChanged: (v) => setState(() => _autoSave = v)),
                  _navRow(Icons.picture_as_pdf_outlined, 'Export Notes as PDF',
                      onTap: () => _showSnack(
                          'Exporting notes as PDF (simulated — no file system access in this prototype).')),
                  _navRow(Icons.restore_outlined, 'Restore Backup',
                      onTap: () => _showSnack(
                          'Restore Backup needs a real cloud backend — not wired in this prototype.')),
                ],
              ),
              const SizedBox(height: 16),
              _sectionCard(
                title: 'Privacy & Security',
                children: [
                  _switchRow(
                      icon: Icons.lock_outline_rounded,
                      label: 'App Lock',
                      value: _appLock,
                      onChanged: (v) => setState(() => _appLock = v)),
                  _switchRow(
                      icon: Icons.fingerprint_rounded,
                      label: 'Fingerprint Login',
                      value: _fingerprintLogin,
                      onChanged: (v) => setState(() => _fingerprintLogin = v)),
                  _switchRow(
                      icon: Icons.face_retouching_natural_rounded,
                      label: 'Face ID Login',
                      value: _faceIdLogin,
                      onChanged: (v) => setState(() => _faceIdLogin = v)),
                  _navRow(
                    Icons.verified_user_outlined,
                    'Two-Factor Authentication',
                    trailing: _twoFactorEnabled ? 'Enabled' : 'Disabled',
                    onTap: () {
                      setState(() => _twoFactorEnabled = !_twoFactorEnabled);
                      _showSnack(_twoFactorEnabled
                          ? 'Two-Factor Authentication enabled'
                          : 'Two-Factor Authentication disabled');
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _sectionCard(
                title: 'Support',
                children: [
                  _navRow(Icons.help_outline_rounded, 'Help Center',
                      onTap: () => _showSnack(
                          'Help Center articles are not bundled in this prototype.')),
                  _navRow(Icons.support_agent_rounded, 'Contact Support',
                      onTap: () => _showSnack(
                          'Contact Support needs a backend — not wired in this prototype.')),
                  _navRow(Icons.star_border_rounded, 'Rate the App',
                      onTap: () => _showSnack(
                          'Thanks! App store rating isn\'t available outside a published app.')),
                  _navRow(Icons.privacy_tip_outlined, 'Privacy Policy',
                      onTap: () => _showSnack(
                          'Privacy Policy page is not included in this UI prototype.')),
                  _navRow(Icons.description_outlined, 'Terms & Conditions',
                      onTap: () => _showSnack(
                          'Terms & Conditions page is not included in this UI prototype.')),
                  _navRow(
                    Icons.info_outline_rounded,
                    'About StudyMate',
                    onTap: () => showAboutDialog(
                      context: context,
                      applicationName: 'StudyMate',
                      applicationVersion: '1.0.0',
                      applicationIcon: const Icon(Icons.school_rounded,
                          color: AppColors.primary, size: 32),
                      children: const [
                        Text(
                            'A smart study planner UI prototype built with Flutter for a mobile app development internship.'),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildStorageUsage(),
              const SizedBox(height: 20),
              CustomButton(
                label: 'Save Changes',
                onPressed: () => _showSnack(
                    'Settings saved locally ✓ (no backend in this prototype)'),
              ),
              const SizedBox(height: 12),
              CustomButton(
                label: 'Log Out',
                outlined: true,
                onPressed: () => Navigator.of(context).pop(),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionCard({required String title, required List<Widget> children}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryDark)),
          const SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }

  Widget _navRow(IconData icon, String label,
      {String? trailing, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(icon, size: 18, color: AppColors.primary),
            const SizedBox(width: 12),
            Expanded(
                child: Text(label, style: const TextStyle(fontSize: 12.5))),
            if (trailing != null)
              Text(trailing,
                  style: const TextStyle(
                      fontSize: 11, color: AppColors.textSecondary)),
            const SizedBox(width: 4),
            const Icon(Icons.chevron_right_rounded,
                size: 18, color: AppColors.textHint),
          ],
        ),
      ),
    );
  }

  Widget _switchRow({
    required IconData icon,
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: const TextStyle(fontSize: 12.5))),
          Switch(
            value: value,
            activeColor: AppColors.primary,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _themeColorRow() {
    final colors = [
      AppColors.primary,
      AppColors.highPriority,
      AppColors.ringBlue,
      AppColors.lowPriority
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          const Icon(Icons.palette_outlined,
              size: 18, color: AppColors.primary),
          const SizedBox(width: 12),
          const Expanded(
              child: Text('Theme Color', style: TextStyle(fontSize: 12.5))),
          ...colors.map(
            (c) => GestureDetector(
              onTap: () => setState(() => _themeColor = c),
              child: Container(
                margin: const EdgeInsets.only(left: 6),
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: c,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _themeColor == c
                        ? AppColors.textPrimary
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStorageUsage() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Storage Usage',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          Row(
            children: [
              SizedBox(
                width: 70,
                height: 70,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const SizedBox(
                      width: 70,
                      height: 70,
                      child: CircularProgressIndicator(
                        value: 1,
                        strokeWidth: 8,
                        backgroundColor: AppColors.border,
                        valueColor:
                            AlwaysStoppedAnimation(AppColors.pastelBlue),
                      ),
                    ),
                    SizedBox(
                      width: 70,
                      height: 70,
                      child: CircularProgressIndicator(
                        value: 0.7,
                        strokeWidth: 8,
                        backgroundColor: Colors.transparent,
                        valueColor: const AlwaysStoppedAnimation(
                            AppColors.primaryLight),
                      ),
                    ),
                    const Text('2.6 GB',
                        style: TextStyle(
                            fontSize: 10, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    _StorageLegendRow(
                        color: AppColors.primaryLight,
                        label: 'Notes',
                        value: '1.8 GB'),
                    _StorageLegendRow(
                        color: AppColors.ringBlue,
                        label: 'Images',
                        value: '650 MB'),
                    _StorageLegendRow(
                        color: AppColors.mediumPriority,
                        label: 'Others',
                        value: '150 MB'),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.pastelMint,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Icon(Icons.check_circle_rounded,
                    size: 14, color: AppColors.lowPriority),
                SizedBox(width: 6),
                Text('Cloud Sync Active',
                    style: TextStyle(
                        fontSize: 11, color: AppColors.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StorageLegendRow extends StatelessWidget {
  final Color color;
  final String label;
  final String value;

  const _StorageLegendRow(
      {required this.color, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Expanded(child: Text(label, style: const TextStyle(fontSize: 11))),
          Text(value,
              style: const TextStyle(
                  fontSize: 11, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
