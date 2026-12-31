import 'package:material_ui/material_ui.dart';

class _ChecklistItem {
  _ChecklistItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.completed = false,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  bool completed;
}

class EmergencyChecklistScreen extends StatefulWidget {
  const EmergencyChecklistScreen({super.key});

  @override
  State<EmergencyChecklistScreen> createState() =>
      _EmergencyChecklistScreenState();
}

class _EmergencyChecklistScreenState extends State<EmergencyChecklistScreen> {
  final List<_ChecklistItem> _items = [
    _ChecklistItem(
      title: 'Food',
      subtitle: '3-day supply of non-perishable packaged food',
      icon: Icons.restaurant_rounded,
    ),
    _ChecklistItem(
      title: 'Water',
      subtitle: 'At least 3 liters per person per day for 3 days',
      icon: Icons.water_drop_rounded,
    ),
    _ChecklistItem(
      title: 'Torch',
      subtitle: 'Flashlight with extra batteries or solar charging',
      icon: Icons.flashlight_on_rounded,
    ),
    _ChecklistItem(
      title: 'First Aid Kit',
      subtitle: 'Bandages, antiseptic, pain relievers, and prescriptions',
      icon: Icons.medical_services_rounded,
    ),
    _ChecklistItem(
      title: 'Power Bank',
      subtitle: 'Fully charged portable charger and phone cables',
      icon: Icons.battery_charging_full_rounded,
    ),
    _ChecklistItem(
      title: 'Important Documents',
      subtitle: 'ID copies, insurance, and emergency contact list',
      icon: Icons.folder_shared_rounded,
    ),
  ];

  int get _completedCount => _items.where((item) => item.completed).length;

  void _resetChecklist() {
    setState(() {
      for (final item in _items) {
        item.completed = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final progress = _items.isEmpty ? 0.0 : _completedCount / _items.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Emergency Checklist',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _completedCount > 0 ? _resetChecklist : null,
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Reset checklist',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Readiness Progress',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '$_completedCount / ${_items.length}',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 10,
                      backgroundColor: colors.primaryContainer,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _completedCount == _items.length
                        ? 'Great job! Your emergency kit is ready.'
                        : 'Check off each item as you prepare it.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          ..._items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                margin: EdgeInsets.zero,
                clipBehavior: Clip.antiAlias,
                child: CheckboxListTile(
                  value: item.completed,
                  onChanged: (value) {
                    setState(() => item.completed = value ?? false);
                  },
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  secondary: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: item.completed
                          ? colors.secondaryContainer
                          : colors.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      item.icon,
                      color: item.completed
                          ? colors.onSecondaryContainer
                          : colors.onPrimaryContainer,
                    ),
                  ),
                  title: Text(
                    item.title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      decoration:
                          item.completed ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  subtitle: Text(
                    item.subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
