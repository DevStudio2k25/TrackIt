import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:trackit/utils/event_provider.dart';
import 'package:trackit/widgets/glass_panel.dart';
import 'package:trackit/widgets/calendar_widget.dart';
import 'package:trackit/widgets/upcoming_event_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final dateFormat = DateFormat('EEEE, MMM d');

    return Scaffold(
      body: Stack(
        children: [
          // Deep Background Gradient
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
                stops: [0.0, 0.6, 1.0],
              ),
            ),
          ),

          // Ambient Glow Particles with Parallax
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 500,
              height: 500,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFF7f0df2).withValues(alpha: 0.2),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            bottom: -100,
            right: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.blue.withValues(alpha: 0.1),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Main Scrollable Content
          Consumer<EventProvider>(
            builder: (context, provider, child) {
              final selectedEvents = provider.eventsForSelectedDate;

              return CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  // Collapsible Header with Calendar
                  SliverAppBar(
                    expandedHeight: 520,
                    floating: false,
                    pinned: true,
                    snap: false,
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    flexibleSpace: LayoutBuilder(
                      builder: (context, constraints) {
                        final expandRatio =
                            ((constraints.maxHeight - kToolbarHeight) /
                                    (520 - kToolbarHeight))
                                .clamp(0.0, 1.0);

                        return FlexibleSpaceBar(
                          background: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  const Color(
                                    0xFF2d1045,
                                  ).withValues(alpha: 0.8),
                                  const Color(
                                    0xFF130b1c,
                                  ).withValues(alpha: 0.9),
                                ],
                              ),
                            ),
                            child: SafeArea(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 16),
                                    // Header
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Opacity(
                                          opacity: expandRatio,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                dateFormat.format(now),
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.grey[400],
                                                  letterSpacing: 1.2,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              const Row(
                                                children: [
                                                  Text(
                                                    'Hello Anni ',
                                                    style: TextStyle(
                                                      fontSize: 28,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.white,
                                                      letterSpacing: -0.5,
                                                    ),
                                                  ),
                                                  Text(
                                                    '👋',
                                                    style: TextStyle(
                                                      fontSize: 28,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            Provider.of<EventProvider>(
                                              context,
                                              listen: false,
                                            ).setSelectedNavIndex(2);
                                          },
                                          child: GlassPanel(
                                            borderRadius: 24,
                                            child: Container(
                                              width: 48,
                                              height: 48,
                                              alignment: Alignment.center,
                                              child: HugeIcon(
                                                icon: HugeIcons
                                                    .strokeRoundedSearch01,
                                                color: Colors.white,
                                                size: 22,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 24),

                                    // Calendar with fade effect
                                    Opacity(
                                      opacity: expandRatio.clamp(0.0, 1.0),
                                      child: Transform.scale(
                                        scale: 0.9 + (expandRatio * 0.1),
                                        child: const CalendarWidget(),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          titlePadding: EdgeInsets.zero,
                          centerTitle: false,
                          title: Opacity(
                            opacity: (1 - expandRatio).clamp(0.0, 1.0),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 16),
                              child: Row(
                                children: [
                                  HugeIcon(
                                    icon: HugeIcons.strokeRoundedCalendar03,
                                    color: const Color(0xFF7f0df2),
                                    size: 24,
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    _isSameDay(
                                          provider.selectedDate,
                                          DateTime.now(),
                                        )
                                        ? 'Today'
                                        : DateFormat(
                                            'MMM d',
                                          ).format(provider.selectedDate),
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // Events List Header
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                    sliver: SliverToBoxAdapter(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              HugeIcon(
                                icon: HugeIcons.strokeRoundedCalendarCheckIn02,
                                color: const Color(0xFF7f0df2),
                                size: 22,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                _isSameDay(
                                      provider.selectedDate,
                                      DateTime.now(),
                                    )
                                    ? 'Today\'s Events'
                                    : DateFormat(
                                        'MMM d Events',
                                      ).format(provider.selectedDate),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                          if (selectedEvents.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF7f0df2),
                                    Color(0xFF4f46e5),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(
                                      0xFF7f0df2,
                                    ).withValues(alpha: 0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Text(
                                '${selectedEvents.length}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),

                  // Events List or Empty State
                  selectedEvents.isEmpty
                      ? SliverFillRemaining(
                          hasScrollBody: false,
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                              ),
                              child: GlassPanel(
                                borderRadius: 20,
                                child: Container(
                                  padding: const EdgeInsets.all(48),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      HugeIcon(
                                        icon: HugeIcons
                                            .strokeRoundedCalendarRemove02,
                                        color: Colors.grey[600]!,
                                        size: 64,
                                      ),
                                      const SizedBox(height: 16),
                                      Text(
                                        'No events on this date',
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.grey[400],
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        'Tap + to add a new event',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )
                      : SliverPadding(
                          padding: const EdgeInsets.only(
                            left: 24,
                            right: 24,
                            bottom: 120,
                          ),
                          sliver: SliverList(
                            delegate: SliverChildBuilderDelegate((
                              context,
                              index,
                            ) {
                              final event = selectedEvents[index];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: UpcomingEventCard(event: event),
                              );
                            }, childCount: selectedEvents.length),
                          ),
                        ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
