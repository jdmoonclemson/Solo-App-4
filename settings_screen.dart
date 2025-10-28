import 'package:flutter/material.dart';
import 'preferences_helper.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final PreferencesHelper _prefsHelper = PreferencesHelper();

  String _sortOrder = 'newest';
  String _viewMode = 'list';
  String _defaultCategory = 'General';
  bool _isLoading = true;

  final List<String> _categories = [
    'General',
    'Work',
    'Personal',
    'Ideas',
    'Shopping',
    'Important',
  ];

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final sortOrder = await _prefsHelper.getSortOrder();
    final viewMode = await _prefsHelper.getViewMode();
    final defaultCategory = await _prefsHelper.getDefaultCategory();

    if (mounted) {
      setState(() {
        _sortOrder = sortOrder;
        _viewMode = viewMode;
        _defaultCategory = defaultCategory;
        _isLoading = false;
      });
    }
  }

  Future<void> _updateSortOrder(String value) async {
    await _prefsHelper.setSortOrder(value);
    setState(() => _sortOrder = value);
    _showSnackBar('Sort order updated');
  }

  Future<void> _updateViewMode(String value) async {
    await _prefsHelper.setViewMode(value);
    setState(() => _viewMode = value);
    _showSnackBar('View mode updated');
  }

  Future<void> _updateDefaultCategory(String value) async {
    await _prefsHelper.setDefaultCategory(value);
    setState(() => _defaultCategory = value);
    _showSnackBar('Default category updated');
  }

  Future<void> _clearAllSettings() async {
    final shouldClear = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Settings'),
        content: const Text(
          'This will reset all app preferences to defaults. Your notes will not be affected.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Clear', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (shouldClear == true) {
      await _prefsHelper.clearAllPreferences();
      await _loadSettings();
      _showSnackBar('Settings cleared successfully');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () => Navigator.pop(context, true),
            tooltip: 'Done',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              children: [
                _buildSectionHeader('Display'),
                _buildSortOrderTile(),
                _buildViewModeTile(),
                const Divider(),
                _buildSectionHeader('Defaults'),
                _buildDefaultCategoryTile(),
                const Divider(),
                _buildSectionHeader('Data'),
                _buildClearSettingsTile(),
                const SizedBox(height: 16),
                _buildInfoCard(),
              ],
            ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }

  Widget _buildSortOrderTile() {
    return ListTile(
      leading: const Icon(Icons.sort),
      title: const Text('Sort Order'),
      subtitle: Text(_getSortOrderLabel(_sortOrder)),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _showSortOrderDialog(),
    );
  }

  Widget _buildViewModeTile() {
    return ListTile(
      leading: Icon(_viewMode == 'grid' ? Icons.grid_view : Icons.view_list),
      title: const Text('View Mode'),
      subtitle: Text(_viewMode == 'grid' ? 'Grid' : 'List'),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _showViewModeDialog(),
    );
  }

  Widget _buildDefaultCategoryTile() {
    return ListTile(
      leading: const Icon(Icons.category),
      title: const Text('Default Category'),
      subtitle: Text(_defaultCategory),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _showDefaultCategoryDialog(),
    );
  }

  Widget _buildClearSettingsTile() {
    return ListTile(
      leading: const Icon(Icons.restore, color: Colors.orange),
      title: const Text('Clear All Settings'),
      subtitle: const Text('Reset preferences to defaults'),
      onTap: _clearAllSettings,
    );
  }

  Widget _buildInfoCard() {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                const Text(
                  'About Storage',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'This app uses two storage methods:\n\n'
              '• SQLite: Stores all your notes with full CRUD operations\n'
              '• SharedPreferences: Stores app settings and preferences\n\n'
              'All data persists across app restarts and device reboots.',
              style: TextStyle(fontSize: 14, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  String _getSortOrderLabel(String order) {
    switch (order) {
      case 'newest':
        return 'Newest First';
      case 'oldest':
        return 'Oldest First';
      case 'title':
        return 'By Title';
      default:
        return 'Newest First';
    }
  }

  void _showSortOrderDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sort Order'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('Newest First'),
              value: 'newest',
              groupValue: _sortOrder,
              onChanged: (value) {
                if (value != null) {
                  _updateSortOrder(value);
                  Navigator.pop(context);
                }
              },
            ),
            RadioListTile<String>(
              title: const Text('Oldest First'),
              value: 'oldest',
              groupValue: _sortOrder,
              onChanged: (value) {
                if (value != null) {
                  _updateSortOrder(value);
                  Navigator.pop(context);
                }
              },
            ),
            RadioListTile<String>(
              title: const Text('By Title'),
              value: 'title',
              groupValue: _sortOrder,
              onChanged: (value) {
                if (value != null) {
                  _updateSortOrder(value);
                  Navigator.pop(context);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showViewModeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('View Mode'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('List View'),
              subtitle: const Text('Traditional list layout'),
              value: 'list',
              groupValue: _viewMode,
              onChanged: (value) {
                if (value != null) {
                  _updateViewMode(value);
                  Navigator.pop(context);
                }
              },
            ),
            RadioListTile<String>(
              title: const Text('Grid View'),
              subtitle: const Text('Card-based grid layout'),
              value: 'grid',
              groupValue: _viewMode,
              onChanged: (value) {
                if (value != null) {
                  _updateViewMode(value);
                  Navigator.pop(context);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showDefaultCategoryDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Default Category'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: _categories.map((category) {
              return RadioListTile<String>(
                title: Text(category),
                value: category,
                groupValue: _defaultCategory,
                onChanged: (value) {
                  if (value != null) {
                    _updateDefaultCategory(value);
                    Navigator.pop(context);
                  }
                },
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
