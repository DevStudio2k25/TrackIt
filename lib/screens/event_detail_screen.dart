import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:trackit/models/event.dart';
import 'package:trackit/utils/event_provider.dart';
import 'package:trackit/widgets/glass_panel.dart';
import 'package:trackit/screens/edit_event_screen.dart';

class EventDetailScreen extends StatelessWidget {
  final Event event;

  const EventDetailScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final daysUntil = event.date.difference(now).inDays;
    final isPast = event.date.isBefore(now);

    return Scaffold(
      body: Stack(
        children: [
          // Background
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0, -0.5),
                radius: 1.5,
                colors: [
                  _getCategoryColor(event.category).withValues(alpha: 0.3),
                  const Color(0xFF0f0816),
                  const Color(0xFF000000),
                ],
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.arrow_back_rounded,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () => _editEvent(context),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFF7f0df2,
                            ).withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.edit_rounded,
                            color: Color(0xFF7f0df2),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      GestureDetector(
                        onTap: () => _showDeleteDialog(context),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.red.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.delete_outline_rounded,
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Event Icon
                        Center(
                          child: Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              gradient: LinearGradient(
                                colors: [
                                  _getCategoryColor(event.category),
                                  _getCategoryColor(
                                    event.category,
                                  ).withValues(alpha: 0.7),
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: _getCategoryColor(
                                    event.category,
                                  ).withValues(alpha: 0.5),
                                  blurRadius: 30,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: Center(
                              child: HugeIcon(
                                icon: _getCategoryIcon(event.category),
                                color: Colors.white,
                                size: 48,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),

                        // Title
                        Center(
                          child: Text(
                            event.title,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Countdown
                        if (!isPast)
                          Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(
                                  0xFF7f0df2,
                                ).withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: const Color(
                                    0xFF7f0df2,
                                  ).withValues(alpha: 0.3),
                                ),
                              ),
                              child: Text(
                                daysUntil == 0
                                    ? 'Today! 🎉'
                                    : daysUntil == 1
                                    ? 'Tomorrow'
                                    : '$daysUntil days remaining',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF7f0df2),
                                ),
                              ),
                            ),
                          ),
                        const SizedBox(height: 32),

                        // Details Cards
                        _buildDetailCard(
                          icon: Icons.calendar_today_rounded,
                          label: 'Date',
                          value: DateFormat(
                            'EEEE, MMMM d, y',
                          ).format(event.date),
                          color: const Color(0xFFec4899),
                        ),
                        const SizedBox(height: 16),

                        if (event.startTime != null)
                          _buildDetailCard(
                            icon: Icons.schedule_rounded,
                            label: 'Time',
                            value: event.endTime != null
                                ? '${event.startTime} - ${event.endTime}'
                                : event.startTime!,
                            color: const Color(0xFF06b6d4),
                          ),
                        if (event.startTime != null) const SizedBox(height: 16),

                        if (event.location != null)
                          _buildDetailCard(
                            icon: Icons.place_rounded,
                            label: 'Location',
                            value: event.location!,
                            color: const Color(0xFF7f0df2),
                          ),
                        if (event.location != null) const SizedBox(height: 16),

                        _buildDetailCard(
                          icon: Icons.category_rounded,
                          label: 'Category',
                          value: event.category,
                          color: _getCategoryColor(event.category),
                        ),
                        const SizedBox(height: 16),

                        if (event.notes != null && event.notes!.isNotEmpty) ...[
                          GlassPanel(
                            borderRadius: 16,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Row(
                                    children: [
                                      Icon(
                                        Icons.notes_rounded,
                                        color: Color(0xFFf59e0b),
                                        size: 20,
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        'Notes',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white70,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    event.notes!,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      color: Colors.white,
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 100),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return GlassPanel(
      borderRadius: 16,
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: color.withValues(alpha: 0.5), blurRadius: 8),
                ],
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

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

  void _editEvent(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => EditEventScreen(event: event)),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1e142d),
        title: const Text(
          'Delete Event',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          'Are you sure you want to delete "${event.title}"?',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Provider.of<EventProvider>(
                context,
                listen: false,
              ).deleteEvent(event.id!);
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Go back to previous screen
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
