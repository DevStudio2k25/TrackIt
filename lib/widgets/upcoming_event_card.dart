import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:trackit/models/event.dart';
import 'package:trackit/widgets/glass_panel.dart';
import 'package:trackit/screens/event_detail_screen.dart';

class UpcomingEventCard extends StatelessWidget {
  final Event event;

  const UpcomingEventCard({super.key, required this.event});

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Work':
        return HugeIcons.strokeRoundedBriefcase01;
      case 'Personal':
        return HugeIcons.strokeRoundedUser;
      case 'Social':
        return HugeIcons.strokeRoundedUserMultiple;
      case 'Holiday':
        return HugeIcons.strokeRoundedAirplaneLanding01;
      default:
        return HugeIcons.strokeRoundedCalendar03;
    }
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final daysUntil = event.date.difference(now).inDays;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => EventDetailScreen(event: event),
          ),
        );
      },
      child: GlassPanel(
        borderRadius: 16,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border(
              left: BorderSide(
                color: _getCategoryColor(event.category).withValues(alpha: 0.6),
                width: 3,
              ),
            ),
          ),
          child: Row(
            children: [
              // Compact Event Icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      _getCategoryColor(event.category),
                      _getCategoryColor(event.category).withValues(alpha: 0.7),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _getCategoryColor(
                        event.category,
                      ).withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: HugeIcon(
                    icon: _getCategoryIcon(event.category),
                    color: Colors.white,
                    size: 22,
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Event Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        letterSpacing: -0.3,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        if (event.startTime != null) ...[
                          Icon(
                            Icons.schedule_rounded,
                            size: 12,
                            color: Colors.grey[500],
                          ),
                          const SizedBox(width: 4),
                          Text(
                            event.endTime != null
                                ? '${event.startTime} - ${event.endTime}'
                                : event.startTime!,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                        if (event.location != null &&
                            event.startTime != null) ...[
                          const SizedBox(width: 8),
                          Text('•', style: TextStyle(color: Colors.grey[600])),
                          const SizedBox(width: 8),
                        ],
                        if (event.location != null)
                          Flexible(
                            child: Row(
                              children: [
                                Icon(
                                  Icons.place_rounded,
                                  size: 12,
                                  color: Colors.grey[500],
                                ),
                                const SizedBox(width: 4),
                                Flexible(
                                  child: Text(
                                    event.location!,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[500],
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),

              // Compact Countdown Badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: _getCategoryColor(
                    event.category,
                  ).withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: _getCategoryColor(
                      event.category,
                    ).withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      daysUntil.toString(),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: _getCategoryColor(event.category),
                        height: 1,
                      ),
                    ),
                    Text(
                      daysUntil == 1 ? 'day' : 'days',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[400],
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Work':
        return const Color(0xFF06b6d4);
      case 'Personal':
        return const Color(0xFF7f0df2);
      case 'Social':
        return const Color(0xFFec4899);
      case 'Holiday':
        return const Color(0xFFf59e0b);
      default:
        return const Color(0xFF7f0df2);
    }
  }
}
