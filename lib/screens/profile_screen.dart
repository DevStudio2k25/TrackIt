import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:trackit/utils/event_provider.dart';
import 'package:trackit/widgets/glass_panel.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0, -0.5),
                radius: 1.5,
                colors: [
                  Color(0xFF2d1045),
                  Color(0xFF0f0816),
                  Color(0xFF000000),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Consumer<EventProvider>(
              builder: (context, provider, child) {
                final totalEvents = provider.events.length;
                final upcomingEvents = provider.events
                    .where((e) => e.date.isAfter(DateTime.now()))
                    .length;
                final pastEvents = totalEvents - upcomingEvents;

                final workEvents = provider.events
                    .where((e) => e.category == 'Work')
                    .length;
                final personalEvents = provider.events
                    .where((e) => e.category == 'Personal')
                    .length;
                final socialEvents = provider.events
                    .where((e) => e.category == 'Social')
                    .length;
                final holidayEvents = provider.events
                    .where((e) => e.category == 'Holiday')
                    .length;

                return SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Row(
                          children: [
                            HugeIcon(
                              icon: HugeIcons.strokeRoundedUser,
                              color: const Color(0xFF7f0df2),
                              size: 28,
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              'Profile',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: -0.5,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 32),

                        // Profile Card
                        GlassPanel(
                          borderRadius: 20,
                          child: Container(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              children: [
                                // Avatar
                                Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF7f0df2),
                                        Color(0xFF4f46e5),
                                      ],
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(
                                          0xFF7f0df2,
                                        ).withValues(alpha: 0.4),
                                        blurRadius: 20,
                                        offset: const Offset(0, 8),
                                      ),
                                    ],
                                  ),
                                  child: const Center(
                                    child: Text(
                                      '👤',
                                      style: TextStyle(fontSize: 40),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                const Text(
                                  'Anni',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Event Organizer',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[400],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Stats Section
                        const Text(
                          'Statistics',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 12),

                        Row(
                          children: [
                            Expanded(
                              child: _StatCard(
                                icon: HugeIcons.strokeRoundedCalendar03,
                                label: 'Total',
                                value: totalEvents.toString(),
                                color: const Color(0xFF7f0df2),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _StatCard(
                                icon: HugeIcons.strokeRoundedCalendarCheckIn02,
                                label: 'Upcoming',
                                value: upcomingEvents.toString(),
                                color: const Color(0xFF06b6d4),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _StatCard(
                                icon: HugeIcons.strokeRoundedCalendarCheckOut02,
                                label: 'Past',
                                value: pastEvents.toString(),
                                color: const Color(0xFFec4899),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 24),

                        // Categories Section
                        const Text(
                          'Categories',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 12),

                        GlassPanel(
                          borderRadius: 16,
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                _CategoryRow(
                                  icon: HugeIcons.strokeRoundedBriefcase01,
                                  label: 'Work',
                                  count: workEvents,
                                  color: const Color(0xFF06b6d4),
                                ),
                                const Divider(
                                  height: 24,
                                  color: Colors.white10,
                                ),
                                _CategoryRow(
                                  icon: HugeIcons.strokeRoundedUser,
                                  label: 'Personal',
                                  count: personalEvents,
                                  color: const Color(0xFF7f0df2),
                                ),
                                const Divider(
                                  height: 24,
                                  color: Colors.white10,
                                ),
                                _CategoryRow(
                                  icon: HugeIcons.strokeRoundedUserMultiple,
                                  label: 'Social',
                                  count: socialEvents,
                                  color: const Color(0xFFec4899),
                                ),
                                const Divider(
                                  height: 24,
                                  color: Colors.white10,
                                ),
                                _CategoryRow(
                                  icon:
                                      HugeIcons.strokeRoundedAirplaneLanding01,
                                  label: 'Holiday',
                                  count: holidayEvents,
                                  color: const Color(0xFFf59e0b),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Settings Section
                        const Text(
                          'Settings',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 12),

                        GlassPanel(
                          borderRadius: 16,
                          child: Column(
                            children: [
                              _SettingsTile(
                                icon: HugeIcons.strokeRoundedNotification03,
                                title: 'Notifications',
                                subtitle: 'Manage event reminders',
                                onTap: () {},
                              ),
                              const Divider(height: 1, color: Colors.white10),
                              _SettingsTile(
                                icon: HugeIcons.strokeRoundedPaintBoard,
                                title: 'Appearance',
                                subtitle: 'Theme and display settings',
                                onTap: () {},
                              ),
                              const Divider(height: 1, color: Colors.white10),
                              _SettingsTile(
                                icon: HugeIcons.strokeRoundedUserEdit01,
                                title: 'Edit Profile',
                                subtitle: 'Update your information',
                                onTap: () {},
                              ),
                              const Divider(height: 1, color: Colors.white10),
                              _SettingsTile(
                                icon: HugeIcons.strokeRoundedInformationCircle,
                                title: 'About',
                                subtitle: 'App version and info',
                                onTap: () {},
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Clear Data Button
                        GestureDetector(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                backgroundColor: const Color(0xFF1e142d),
                                title: const Text(
                                  'Clear All Events?',
                                  style: TextStyle(color: Colors.white),
                                ),
                                content: const Text(
                                  'This will delete all your events. This action cannot be undone.',
                                  style: TextStyle(color: Colors.white70),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      provider.clearAllEvents();
                                      Navigator.pop(context);
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text('All events cleared'),
                                          backgroundColor: Color(0xFF7f0df2),
                                        ),
                                      );
                                    },
                                    child: const Text(
                                      'Clear All',
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                          child: GlassPanel(
                            borderRadius: 16,
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  HugeIcon(
                                    icon: HugeIcons.strokeRoundedDelete02,
                                    color: Colors.red[400]!,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Clear All Events',
                                    style: TextStyle(
                                      color: Colors.red[400],
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 100),
                      ],
                    ),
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

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      borderRadius: 16,
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            HugeIcon(icon: icon, color: color, size: 24),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final int count;
  final Color color;

  const _CategoryRow({
    required this.icon,
    required this.label,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
          ),
          child: Center(
            child: HugeIcon(icon: icon, color: color, size: 20),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
          ),
          child: Text(
            count.toString(),
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            HugeIcon(icon: icon, color: const Color(0xFF7f0df2), size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 13, color: Colors.grey[500]),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.grey[600], size: 20),
          ],
        ),
      ),
    );
  }
}
