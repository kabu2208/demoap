import 'package:material_ui/material_ui.dart';

class _ResponsePhase {
  const _ResponsePhase({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.steps,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final List<String> steps;
}

class DisasterResponseScreen extends StatelessWidget {
  const DisasterResponseScreen({super.key});

  static const List<_ResponsePhase> _phases = [
    _ResponsePhase(
      title: 'Before a Disaster',
      subtitle: 'Plan ahead and prepare essentials',
      icon: Icons.event_available_rounded,
      accentColor: Colors.indigo,
      steps: [
        'Keep an emergency kit with food, water, torch, and first aid.',
        'Save important helpline numbers (112, 100, 101, 108, 1078).',
        'Identify safe exits and a family meeting point.',
        'Store copies of key documents in a waterproof pouch.',
      ],
    ),
    _ResponsePhase(
      title: 'During a Disaster',
      subtitle: 'Stay calm and protect yourself first',
      icon: Icons.warning_amber_rounded,
      accentColor: Colors.orange,
      steps: [
        'Follow official alerts and evacuation instructions immediately.',
        'Stay away from windows, loose structures, and downed power lines.',
        'Avoid elevators and never walk or drive through floodwater.',
        'Conserve phone battery for emergency calls and updates.',
      ],
    ),
    _ResponsePhase(
      title: 'After a Disaster',
      subtitle: 'Assess damage safely and recover',
      icon: Icons.verified_user_rounded,
      accentColor: Colors.green,
      steps: [
        'Check yourself and others for injuries; call 108 if needed.',
        'Inspect structures carefully before re-entering damaged buildings.',
        'Log damage records with photos inside DamageVA for reporting.',
        'Use boiled or bottled water until local supplies are declared safe.',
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
          'Disaster Response',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
          ),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        itemCount: _phases.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final phase = _phases[index];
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
                          color: phase.accentColor.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          phase.icon,
                          color: phase.accentColor,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              phase.title,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                                color: colors.onSurface,
                              ),
                            ),
                            Text(
                              phase.subtitle,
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
                  ...phase.steps.map(
                    (step) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Icon(
                              Icons.check_circle_outline_rounded,
                              size: 18,
                              color: phase.accentColor,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              step,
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
        },
      ),
    );
  }
}
