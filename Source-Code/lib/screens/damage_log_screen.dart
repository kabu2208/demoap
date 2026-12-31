import 'package:material_ui/material_ui.dart';

import 'add_damage_record_screen.dart';
import 'damage_detail_screen.dart';

class DamageRecord {
  const DamageRecord({
    required this.title,
    required this.date,
    required this.severity,
    required this.status,
    required this.location,
    this.description = '',
    this.category = 'Structural',
    this.photoPath,
    this.photoPaths = const [],
  });

  final String title;
  final String date;
  final String severity;
  final String status;
  final String location;
  final String description;
  final String category;
  final String? photoPath;
  final List<String> photoPaths;
}

class DamageLogScreen extends StatefulWidget {
  const DamageLogScreen({super.key});

  @override
  State<DamageLogScreen> createState() => _DamageLogScreenState();
}

class _DamageLogScreenState extends State<DamageLogScreen> {
  final List<DamageRecord> _records = [
    const DamageRecord(
      title: 'North Wall Crack',
      date: '31 Dec 2026',
      severity: 'High',
      status: 'Reported',
      location: 'Block A · Floor 2',
      category: 'Structural',
    ),
    const DamageRecord(
      title: 'Roof Water Seepage',
      date: '29 Dec 2026',
      severity: 'Medium',
      status: 'Under Repair',
      location: 'Main Terrace',
      category: 'Plumbing',
    ),
    const DamageRecord(
      title: 'Window Frame Dent',
      date: '26 Dec 2026',
      severity: 'Low',
      status: 'Resolved',
      location: 'Room 104',
      category: 'Exterior',
    ),
    const DamageRecord(
      title: 'Corridor Tile Chip',
      date: '22 Dec 2026',
      severity: 'Low',
      status: 'Resolved',
      location: 'Ground Floor Hall',
      category: 'Interior',
    ),
  ];

  Future<void> _openAddForm() async {
    final newRecord = await Navigator.of(context).push<DamageRecord>(
      MaterialPageRoute(builder: (_) => const AddDamageRecordScreen()),
    );
    if (newRecord != null && mounted) {
      setState(() => _records.insert(0, newRecord));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Saved "${newRecord.title}"')),
      );
    }
  }

  Future<void> _openDetail(int index) async {
    final result = await Navigator.of(context).push<Object?>(
      MaterialPageRoute(
        builder: (_) => DamageDetailScreen(record: _records[index]),
      ),
    );
    if (!mounted) return;
    if (result == 'delete') {
      final removed = _records[index];
      setState(() => _records.removeAt(index));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Deleted "${removed.title}"')),
      );
    } else if (result is DamageRecord) {
      setState(() => _records[index] = result);
    }
  }

  Future<void> _openEditForm(int index) async {
    final updatedRecord = await Navigator.of(context).push<DamageRecord>(
      MaterialPageRoute(
        builder: (_) => AddDamageRecordScreen(initialRecord: _records[index]),
      ),
    );
    if (updatedRecord != null && mounted) {
      setState(() => _records[index] = updatedRecord);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Updated "${updatedRecord.title}"')),
      );
    }
  }

  Future<void> _confirmDelete(int index) async {
    final record = _records[index];
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete record?'),
        content: Text(
          'Are you sure you want to delete "${record.title}"? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() => _records.removeAt(index));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Deleted "${record.title}"')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Damage Log',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${_records.length} Records',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colors.onPrimaryContainer,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddForm,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Record'),
      ),
      body: _records.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.assignment_outlined,
                      size: 56,
                      color: colors.onSurfaceVariant,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No damage records',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tap "Add Record" to log a new damage entry.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
              itemCount: _records.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                return _DamageRecordCard(
                  record: _records[index],
                  onTap: () => _openDetail(index),
                  onEdit: () => _openEditForm(index),
                  onDelete: () => _confirmDelete(index),
                );
              },
            ),
    );
  }
}

class _DamageRecordCard extends StatelessWidget {
  const _DamageRecordCard({
    required this.record,
    this.onTap,
    this.onEdit,
    this.onDelete,
  });

  final DamageRecord record;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final (severityBg, severityFg, severityAccent, severityIcon) =
        switch (record.severity) {
      'High' => (
          Colors.red.withValues(alpha: 0.14),
          Colors.red.shade800,
          Colors.red,
          Icons.priority_high_rounded,
        ),
      'Medium' => (
          Colors.orange.withValues(alpha: 0.16),
          Colors.orange.shade900,
          Colors.orange,
          Icons.warning_amber_rounded,
        ),
      _ => (
          Colors.green.withValues(alpha: 0.15),
          Colors.green.shade800,
          Colors.green,
          Icons.check_circle_outline_rounded,
        ),
    };

    final (statusBg, statusFg) = switch (record.status) {
      'Reported' => (
          Colors.indigo.withValues(alpha: 0.14),
          Colors.indigo.shade800,
        ),
      'Under Repair' => (
          Colors.amber.withValues(alpha: 0.2),
          Colors.brown.shade800,
        ),
      _ => (Colors.green.withValues(alpha: 0.15), Colors.green.shade800),
    };

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: severityBg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: severityAccent.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Icon(severityIcon, color: severityAccent, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        record.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        record.location,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.edit_outlined,
                    color: colors.onSurfaceVariant,
                    size: 20,
                  ),
                  tooltip: 'Edit record',
                  onPressed: onEdit,
                ),
                IconButton(
                  icon: Icon(
                    Icons.delete_outline_rounded,
                    color: colors.error,
                    size: 20,
                  ),
                  tooltip: 'Delete record',
                  onPressed: onDelete,
                ),
              ],
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                _Badge(
                  icon: Icons.calendar_today_rounded,
                  label: record.date,
                  backgroundColor: colors.surfaceContainerHighest,
                  foregroundColor: colors.onSurfaceVariant,
                ),
                _Badge(
                  icon: Icons.speed_rounded,
                  label: 'Severity: ${record.severity}',
                  backgroundColor: severityBg,
                  foregroundColor: severityFg,
                ),
                _Badge(
                  icon: Icons.flag_rounded,
                  label: record.status,
                  backgroundColor: statusBg,
                  foregroundColor: statusFg,
                ),
              ],
            ),
          ],
        ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.icon,
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
  });

  final IconData icon;
  final String label;
  final Color backgroundColor;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: foregroundColor),
          const SizedBox(width: 5),
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: foregroundColor,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
