import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../services/damage_database.dart';
import 'add_damage_record_screen.dart';
import 'damage_detail_screen.dart';

class DamageRecord {
  const DamageRecord({
    this.id,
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

  final int? id;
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
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedSeverity = 'All';
  String _selectedCategory = 'All';
  String _selectedStatus = 'All';

  static const List<String> _severityFilters = [
    'All',
    'Low',
    'Medium',
    'High',
  ];

  static const List<String> _statusFilters = [
    'All',
    'Reported',
    'Under Repair',
    'Resolved',
  ];

  static const List<String> _categoryFilters = [
    'All',
    'Structural',
    'Electrical',
    'Plumbing',
    'Exterior',
    'Interior',
    'Safety',
  ];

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

  List<DamageRecord> get _filteredRecords {
    final query = _searchQuery.trim().toLowerCase();
    return _records.where((record) {
      final matchesSeverity =
          _selectedSeverity == 'All' || record.severity == _selectedSeverity;
      final matchesCategory =
          _selectedCategory == 'All' || record.category == _selectedCategory;
      final matchesStatus =
          _selectedStatus == 'All' || record.status == _selectedStatus;
      final matchesQuery = query.isEmpty ||
          record.title.toLowerCase().contains(query) ||
          record.location.toLowerCase().contains(query) ||
          record.category.toLowerCase().contains(query) ||
          record.description.toLowerCase().contains(query);
      return matchesSeverity && matchesCategory && matchesStatus && matchesQuery;
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _loadFromDatabase();
  }

  Future<void> _loadFromDatabase() async {
    try {
      final stored = await DamageDatabase.instance.getAllRecords();
      if (stored.isNotEmpty && mounted) {
        setState(() {
          _records
            ..clear()
            ..addAll(stored);
        });
      }
    } catch (_) {
      // Keep default in-memory records on platforms without SQLite support.
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openAddForm() async {
    final newRecord = await Navigator.of(context).push<DamageRecord>(
      MaterialPageRoute(builder: (_) => const AddDamageRecordScreen()),
    );
    if (newRecord != null && mounted) {
      DamageRecord saved = newRecord;
      try {
        saved = await DamageDatabase.instance.insertRecord(newRecord);
      } catch (_) {}
      if (!mounted) return;
      setState(() => _records.insert(0, saved));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Saved "${saved.title}"')),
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
      if (removed.id != null) {
        try {
          await DamageDatabase.instance.deleteRecord(removed.id!);
        } catch (_) {}
      }
      if (!mounted) return;
      setState(() => _records.removeAt(index));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Deleted "${removed.title}"')),
      );
    } else if (result is DamageRecord) {
      if (result.id != null) {
        try {
          await DamageDatabase.instance.updateRecord(result);
        } catch (_) {}
      }
      if (!mounted) return;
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
      if (updatedRecord.id != null) {
        try {
          await DamageDatabase.instance.updateRecord(updatedRecord);
        } catch (_) {}
      }
      if (!mounted) return;
      setState(() => _records[index] = updatedRecord);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Updated "${updatedRecord.title}"')),
      );
    }
  }

  Future<void> _cycleStatus(int index) async {
    final current = _records[index];
    final nextStatus = switch (current.status) {
      'Reported' => 'Under Repair',
      'Under Repair' => 'Resolved',
      _ => 'Reported',
    };
    final updated = DamageRecord(
      id: current.id,
      title: current.title,
      date: current.date,
      severity: current.severity,
      status: nextStatus,
      location: current.location,
      description: current.description,
      category: current.category,
      photoPath: current.photoPath,
      photoPaths: current.photoPaths,
    );
    if (updated.id != null) {
      try {
        await DamageDatabase.instance.updateRecord(updated);
      } catch (_) {}
    }
    if (!mounted) return;
    setState(() => _records[index] = updated);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Status updated to $nextStatus')),
    );
  }

  Future<void> _copyFilteredSummary() async {
    final items = _filteredRecords;
    if (items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No records to copy')),
      );
      return;
    }

    final buffer = StringBuffer()
      ..writeln('DamageVA Inspection Summary (${items.length} records)')
      ..writeln('----------------------------------------');
    for (final r in items) {
      buffer.writeln(
        '• ${r.title} [${r.severity}] (${r.status}) - ${r.location} (${r.date})',
      );
    }

    await Clipboard.setData(ClipboardData(text: buffer.toString().trim()));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied ${items.length} record(s) to clipboard')),
    );
  }

  Future<bool> _confirmDeleteDialog(DamageRecord record) async {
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
    return confirmed == true;
  }

  Future<void> _deleteRecordAt(int index) async {
    final record = _records[index];
    if (record.id != null) {
      try {
        await DamageDatabase.instance.deleteRecord(record.id!);
      } catch (_) {}
    }
    if (!mounted) return;
    setState(() => _records.removeAt(index));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Deleted "${record.title}"')),
    );
  }

  Future<void> _confirmDelete(int index) async {
    final confirmed = await _confirmDeleteDialog(_records[index]);
    if (confirmed && mounted) {
      await _deleteRecordAt(index);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final filtered = _filteredRecords;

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
          IconButton(
            onPressed: _copyFilteredSummary,
            tooltip: 'Copy summary',
            icon: const Icon(Icons.copy_all_rounded),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Container(
                key: ValueKey(filtered.length),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${filtered.length} Records',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
                  ),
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
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _searchQuery = value),
              decoration: InputDecoration(
                hintText: 'Search title, location, or category...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _severityFilters.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final item = _severityFilters[index];
                final selected = _selectedSeverity == item;
                return FilterChip(
                  label: Text(item == 'All' ? 'All Severities' : item),
                  selected: selected,
                  onSelected: (_) => setState(() => _selectedSeverity = item),
                );
              },
            ),
          ),
          const SizedBox(height: 6),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _statusFilters.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final item = _statusFilters[index];
                final selected = _selectedStatus == item;
                return FilterChip(
                  label: Text(item == 'All' ? 'All Statuses' : item),
                  selected: selected,
                  onSelected: (_) => setState(() => _selectedStatus = item),
                );
              },
            ),
          ),
          const SizedBox(height: 6),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categoryFilters.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final item = _categoryFilters[index];
                final selected = _selectedCategory == item;
                return FilterChip(
                  label: Text(item == 'All' ? 'All Categories' : item),
                  selected: selected,
                  onSelected: (_) => setState(() => _selectedCategory = item),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            size: 52,
                            color: colors.onSurfaceVariant,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _records.isEmpty
                                ? 'No damage records'
                                : 'No matching records',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _records.isEmpty
                                ? 'Tap "Add Record" to log a new damage entry.'
                                : 'Try clearing your search or filters.',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          if (_records.isNotEmpty) ...[
                            const SizedBox(height: 14),
                            OutlinedButton.icon(
                              onPressed: () {
                                _searchController.clear();
                                setState(() {
                                  _searchQuery = '';
                                  _selectedSeverity = 'All';
                                  _selectedStatus = 'All';
                                  _selectedCategory = 'All';
                                });
                              },
                              icon: const Icon(Icons.filter_alt_off_rounded),
                              label: const Text('Clear Filters'),
                            ),
                          ],
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics(),
                    ),
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 96),
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final record = filtered[index];
                      final realIndex = _records.indexOf(record);
                      return Dismissible(
                        key: ValueKey(
                          record.id ?? '${record.title}_${record.date}_$realIndex',
                        ),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          decoration: BoxDecoration(
                            color: colors.errorContainer,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(
                            Icons.delete_outline_rounded,
                            color: colors.onErrorContainer,
                          ),
                        ),
                        confirmDismiss: (_) => _confirmDeleteDialog(record),
                        onDismissed: (_) => _deleteRecordAt(realIndex),
                        child: _DamageRecordCard(
                          record: record,
                          onTap: () => _openDetail(realIndex),
                          onEdit: () => _openEditForm(realIndex),
                          onDelete: () => _confirmDelete(realIndex),
                          onStatusTap: () => _cycleStatus(realIndex),
                        ),
                      );
                    },
                  ),
          ),
        ],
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
    this.onStatusTap,
  });

  final DamageRecord record;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onStatusTap;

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
                InkWell(
                  onTap: onStatusTap,
                  borderRadius: BorderRadius.circular(12),
                  child: _Badge(
                    icon: Icons.flag_rounded,
                    label: record.status,
                    backgroundColor: statusBg,
                    foregroundColor: statusFg,
                  ),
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
