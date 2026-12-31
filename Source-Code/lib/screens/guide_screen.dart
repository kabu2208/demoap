import 'package:material_ui/material_ui.dart';

import 'disaster_response_screen.dart';
import 'emergency_checklist_screen.dart';
import 'emergency_contacts_screen.dart';

class _SafetyGuideItem {
  const _SafetyGuideItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.tips,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final List<String> tips;
}

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  static const List<_SafetyGuideItem> _guides = [
    _SafetyGuideItem(
      title: 'Floods',
      subtitle: 'Stay on high ground and avoid moving water',
      icon: Icons.water_rounded,
      accentColor: Colors.blue,
      tips: [
        'Move immediately to higher ground and stay away from rivers or drains.',
        'Never walk, swim, or drive through floodwater.',
        'Turn off main electricity and gas if water enters the building.',
        'Keep drinking water, flashlights, and emergency contacts ready.',
      ],
    ),
    _SafetyGuideItem(
      title: 'Fires',
      subtitle: 'Evacuate quickly and stay low beneath smoke',
      icon: Icons.local_fire_department_rounded,
      accentColor: Colors.deepOrange,
      tips: [
        'Raise the alarm immediately and use stairs—never elevators.',
        'Stay low to the floor where the air is cleaner if smoke is present.',
        'Test closed doors with the back of your hand before opening.',
        'Call emergency services once you reach a safe assembly point.',
      ],
    ),
    _SafetyGuideItem(
      title: 'Earthquakes',
      subtitle: 'Drop, cover, and hold on until shaking stops',
      icon: Icons.vibration_rounded,
      accentColor: Colors.amber,
      tips: [
        'Drop to your hands and knees, take cover under sturdy furniture, and hold on.',
        'Stay away from glass windows, mirrors, and heavy hanging objects.',
        'If outdoors, move to an open area clear of buildings and power lines.',
        'Be prepared for aftershocks and check for gas leaks after shaking ends.',
      ],
    ),
    _SafetyGuideItem(
      title: 'Storms',
      subtitle: 'Secure loose items and shelter indoors',
      icon: Icons.thunderstorm_rounded,
      accentColor: Colors.indigo,
      tips: [
        'Move indoors away from windows, skylights, and glass doors.',
        'Unplug non-essential electronics to prevent surge damage.',
        'Avoid using corded phones or standing under tall trees.',
        'Monitor official weather alerts before stepping back outside.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Disaster Safety Guide',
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
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.health_and_safety_rounded,
                  size: 32,
                  color: colors.onPrimaryContainer,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Preparedness saves lives',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Quick safety checklists for common disasters.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onPrimaryContainer.withValues(alpha: 0.85),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: colors.secondaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  Icons.checklist_rounded,
                  color: colors.onSecondaryContainer,
                ),
              ),
              title: Text(
                'Emergency Preparation Checklist',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              subtitle: Text(
                'Track food, water, torch, and first aid readiness',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const EmergencyChecklistScreen(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.phone_in_talk_rounded,
                  color: Colors.red,
                ),
              ),
              title: Text(
                'Emergency Contacts (India)',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              subtitle: Text(
                'Tap-to-call 112, Police, Fire, Ambulance & more',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const EmergencyContactsScreen(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.indigo.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.shield_outlined,
                  color: Colors.indigo,
                ),
              ),
              title: Text(
                'Disaster Response Guide',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              subtitle: Text(
                'Before, during, and after safety instructions',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const DisasterResponseScreen(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          ..._guides.map(
            (guide) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _SafetyGuideCard(guide: guide),
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colors.secondaryContainer,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  color: colors.onSecondaryContainer,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Documentation Tip',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colors.onSecondaryContainer,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Only photograph and inspect damaged areas once authorities declare the site safe. Log severity and location details for faster repairs and insurance claims.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSecondaryContainer,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SafetyGuideCard extends StatelessWidget {
  const _SafetyGuideCard({required this.guide});

  final _SafetyGuideItem guide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: guide.accentColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    guide.icon,
                    color: guide.accentColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        guide.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: colors.onSurface,
                        ),
                      ),
                      Text(
                        guide.subtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            ...guide.tips.map(
              (tip) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Icon(
                        Icons.check_circle_rounded,
                        size: 16,
                        color: guide.accentColor,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        tip,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurface,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
