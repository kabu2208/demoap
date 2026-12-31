import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class _EmergencyContact {
  const _EmergencyContact({
    required this.name,
    required this.number,
    required this.description,
    required this.icon,
    required this.accentColor,
  });

  final String name;
  final String number;
  final String description;
  final IconData icon;
  final Color accentColor;
}

class EmergencyContactsScreen extends StatelessWidget {
  const EmergencyContactsScreen({super.key});

  static const List<_EmergencyContact> _contacts = [
    _EmergencyContact(
      name: 'National Emergency Helpline',
      number: '112',
      description: 'All-in-one emergency response across India',
      icon: Icons.emergency_rounded,
      accentColor: Colors.red,
    ),
    _EmergencyContact(
      name: 'Police',
      number: '100',
      description: 'Law enforcement and immediate protection',
      icon: Icons.local_police_rounded,
      accentColor: Colors.indigo,
    ),
    _EmergencyContact(
      name: 'Fire & Rescue',
      number: '101',
      description: 'Fire emergencies and rescue operations',
      icon: Icons.local_fire_department_rounded,
      accentColor: Colors.deepOrange,
    ),
    _EmergencyContact(
      name: 'Ambulance',
      number: '108',
      description: 'Medical emergencies and patient transport',
      icon: Icons.medical_services_rounded,
      accentColor: Colors.green,
    ),
    _EmergencyContact(
      name: 'Disaster Management',
      number: '1078',
      description: 'NDMA disaster relief and coordination',
      icon: Icons.support_agent_rounded,
      accentColor: Colors.amber,
    ),
    _EmergencyContact(
      name: 'Women Helpline',
      number: '1091',
      description: '24/7 women safety and assistance',
      icon: Icons.shield_rounded,
      accentColor: Colors.purple,
    ),
    _EmergencyContact(
      name: 'Child Helpline',
      number: '1098',
      description: 'Emergency support for children in distress',
      icon: Icons.child_care_rounded,
      accentColor: Colors.teal,
    ),
  ];

  Future<void> _callNumber(BuildContext context, _EmergencyContact contact) async {
    final uri = Uri(scheme: 'tel', path: contact.number);
    try {
      final launched = await launchUrl(uri);
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open dialer for ${contact.number}')),
        );
      }
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Dial ${contact.number} (${contact.name})')),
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
          'Emergency Contacts',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.red.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.red.withValues(alpha: 0.28)),
            ),
            child: Row(
              children: [
                const Icon(Icons.phone_in_talk_rounded,
                    color: Colors.red, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Indian Emergency Services',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: Colors.red.shade800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Tap any card or call button to dial immediately.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ..._contacts.map(
            (contact) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                margin: EdgeInsets.zero,
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  onTap: () => _callNumber(context, contact),
                  leading: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: contact.accentColor.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      contact.icon,
                      color: contact.accentColor,
                      size: 24,
                    ),
                  ),
                  title: Text(
                    contact.name,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 2),
                      Text(
                        contact.description,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        contact.number,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: contact.accentColor,
                        ),
                      ),
                    ],
                  ),
                  trailing: FilledButton.tonal(
                    onPressed: () => _callNumber(context, contact),
                    style: FilledButton.styleFrom(
                      backgroundColor:
                          contact.accentColor.withValues(alpha: 0.14),
                      foregroundColor: contact.accentColor,
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(12),
                    ),
                    child: const Icon(Icons.call_rounded, size: 20),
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
