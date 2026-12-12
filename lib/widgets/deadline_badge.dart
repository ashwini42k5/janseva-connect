import 'package:flutter/material.dart';
import '../models/scheme.dart';

class DeadlineBadge extends StatelessWidget {
  final Scheme scheme;
  final bool compact; // compact: only show Closed / Closing soon badges

  const DeadlineBadge({super.key, required this.scheme, this.compact = false});

  @override
  Widget build(BuildContext context) {
    final days = scheme.daysLeft;
    if (days == null) return const SizedBox.shrink();

    final kn = Localizations.localeOf(context).languageCode == 'kn';
    final String label;
    final Color color;
    final IconData icon;

    if (days < 0) {
      label = kn ? 'ಮುಕ್ತಾಯವಾಗಿದೆ' : 'Closed';
      color = Colors.grey;
      icon = Icons.event_busy;
    } else if (days == 0) {
      label = kn ? 'ಇಂದೇ ಕೊನೆಯ ದಿನ' : 'Last day today';
      color = Colors.red;
      icon = Icons.timer;
    } else if (days <= closingSoonDays) {
      label = kn ? '$days ದಿನಗಳಲ್ಲಿ ಮುಕ್ತಾಯ' : 'Closing in $days days';
      color = Colors.deepOrange;
      icon = Icons.timer;
    } else if (!compact) {
      label = '${kn ? 'ಕೊನೆಯ ದಿನಾಂಕ' : 'Last date'}: ${scheme.deadline}';
      color = Colors.green;
      icon = Icons.event;
    } else {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.only(top: compact ? 6 : 0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}