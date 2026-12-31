import 'package:material_ui/material_ui.dart';

import 'damage_log_screen.dart';

class AddDamageRecordScreen extends StatefulWidget {
  const AddDamageRecordScreen({super.key, this.initialRecord});

  final DamageRecord? initialRecord;

  @override
  State<AddDamageRecordScreen> createState() => _AddDamageRecordScreenState();
}

class _AddDamageRecordScreenState extends State<AddDamageRecordScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _locationController;

  late String _category;
  late String _severity;
  late String _status;

  bool get _isEditing => widget.initialRecord != null;

  static const List<String> _categories = [
    'Structural',
    'Electrical',
    'Plumbing',
    'Exterior',
    'Interior',
    'Safety',
  ];

  static const List<String> _statuses = [
    'Open',
    'In Progress',
    'Resolved',
  ];

  @override
  void initState() {
    super.initState();
    final initial = widget.initialRecord;
    _titleController = TextEditingController(text: initial?.title ?? '');
    _descriptionController =
        TextEditingController(text: initial?.description ?? '');
    _locationController = TextEditingController(text: initial?.location ?? '');
    _category = initial?.category ?? 'Structural';
    _severity = initial?.severity ?? 'Medium';
    _status = initial?.status ?? 'Open';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _saveRecord() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final now = DateTime.now();
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final formattedDate = widget.initialRecord?.date ??
        '${now.day} ${months[now.month - 1]} ${now.year}';

    final record = DamageRecord(
      title: _titleController.text.trim(),
      date: formattedDate,
      severity: _severity,
      status: _status,
      location: _locationController.text.trim(),
      description: _descriptionController.text.trim(),
      category: _category,
    );

    Navigator.of(context).pop(record);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing ? 'Edit Damage Record' : 'Add Damage Record',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            Text(
              'Record Details',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _titleController,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Title',
                hintText: 'e.g. North Wall Crack',
                prefixIcon: Icon(Icons.title_rounded),
              ),
              validator: (value) => (value == null || value.trim().isEmpty)
                  ? 'Please enter a title'
                  : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Description',
                hintText: 'Describe the damage observed...',
                alignLabelWithHint: true,
                prefixIcon: Padding(
                  padding: EdgeInsets.only(bottom: 40),
                  child: Icon(Icons.description_outlined),
                ),
              ),
              validator: (value) => (value == null || value.trim().isEmpty)
                  ? 'Please enter a description'
                  : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _locationController,
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(
                labelText: 'Location',
                hintText: 'e.g. Block A · Floor 2',
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
              validator: (value) => (value == null || value.trim().isEmpty)
                  ? 'Please enter a location'
                  : null,
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              value: _category,
              decoration: const InputDecoration(
                labelText: 'Category',
                prefixIcon: Icon(Icons.category_outlined),
              ),
              items: _categories
                  .map(
                    (cat) => DropdownMenuItem(
                      value: cat,
                      child: Text(cat),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _category = value);
                }
              },
            ),
            const SizedBox(height: 22),
            Text(
              'Severity Level',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(
                  value: 'Low',
                  label: Text('Low'),
                  icon: Icon(Icons.check_circle_outline_rounded),
                ),
                ButtonSegment(
                  value: 'Medium',
                  label: Text('Medium'),
                  icon: Icon(Icons.warning_amber_rounded),
                ),
                ButtonSegment(
                  value: 'High',
                  label: Text('High'),
                  icon: Icon(Icons.priority_high_rounded),
                ),
              ],
              selected: {_severity},
              onSelectionChanged: (selection) {
                setState(() => _severity = selection.first);
              },
            ),
            if (_isEditing) ...[
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                value: _status,
                decoration: const InputDecoration(
                  labelText: 'Status',
                  prefixIcon: Icon(Icons.flag_outlined),
                ),
                items: _statuses
                    .map(
                      (status) => DropdownMenuItem(
                        value: status,
                        child: Text(status),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _status = value);
                  }
                },
              ),
            ],
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _saveRecord,
                icon: Icon(_isEditing ? Icons.update_rounded : Icons.save_rounded),
                label: Text(
                  _isEditing ? 'Update Record' : 'Save Record',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: colors.primary,
                  foregroundColor: colors.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
