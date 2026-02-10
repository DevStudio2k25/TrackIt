import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trackit/utils/event_provider.dart';
import 'package:trackit/widgets/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'events_list_screen.dart';
import 'search_screen.dart';
import 'profile_screen.dart';
import 'add_event_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<EventProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          body: Stack(
            children: [
              // Page Content
              IndexedStack(
                index: provider.selectedNavIndex,
                children: const [
                  HomeScreen(),
                  EventsListScreen(),
                  SearchScreen(),
                  ProfileScreen(),
                ],
              ),

              // Bottom Navigation
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: BottomNavBar(
                  currentIndex: provider.selectedNavIndex,
                  onNavTap: (index) {
                    provider.setSelectedNavIndex(index);
                  },
                  onAddPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AddEventScreen(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
