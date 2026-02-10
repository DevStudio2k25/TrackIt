import 'package:trackit/models/event.dart';
import 'package:trackit/utils/storage_helper.dart';

Future<void> addTestEvents() async {
  // Check if events already exist
  final existingEvents = await StorageHelper.instance.readAllEvents();
  if (existingEvents.isNotEmpty) {
    // Events already exist, skipping test data
    return;
  }

  final now = DateTime.now();

  final testEvents = [
    // Today's events (3)
    Event(
      title: 'Morning Team Meeting',
      date: now,
      startTime: '9:00 AM',
      endTime: '10:00 AM',
      location: 'Conference Room A',
      category: 'Work',
      notes: 'Discuss project updates and weekly goals',
    ),
    Event(
      title: 'Lunch with Sarah',
      date: now,
      startTime: '12:30 PM',
      endTime: '1:30 PM',
      location: 'Downtown Cafe',
      category: 'Social',
      notes: 'Catch up over lunch',
    ),
    Event(
      title: 'Gym Workout',
      date: now,
      startTime: '6:00 PM',
      endTime: '7:30 PM',
      location: 'Fitness Center',
      category: 'Personal',
      notes: 'Leg day routine',
    ),

    // Tomorrow's events (2)
    Event(
      title: 'Client Presentation',
      date: now.add(const Duration(days: 1)),
      startTime: '10:00 AM',
      endTime: '11:30 AM',
      location: 'Virtual Meeting',
      category: 'Work',
      notes: 'Present Q1 results to stakeholders',
    ),
    Event(
      title: 'Dentist Appointment',
      date: now.add(const Duration(days: 1)),
      startTime: '3:00 PM',
      endTime: '4:00 PM',
      location: 'Smile Dental Clinic',
      category: 'Personal',
      notes: 'Regular checkup',
    ),

    // Day after tomorrow (2)
    Event(
      title: 'Birthday Party - Mike',
      date: now.add(const Duration(days: 2)),
      startTime: '7:00 PM',
      endTime: '11:00 PM',
      location: 'Mike\'s House',
      category: 'Social',
      notes: 'Don\'t forget the gift!',
    ),
    Event(
      title: 'Code Review Session',
      date: now.add(const Duration(days: 2)),
      startTime: '2:00 PM',
      endTime: '3:30 PM',
      location: 'Office',
      category: 'Work',
      notes: 'Review new feature implementations',
    ),

    // Next week events (3)
    Event(
      title: 'Weekend Trip Planning',
      date: now.add(const Duration(days: 5)),
      startTime: '10:00 AM',
      endTime: '12:00 PM',
      location: 'Home',
      category: 'Personal',
      notes: 'Plan itinerary for beach trip',
    ),
    Event(
      title: 'Team Building Activity',
      date: now.add(const Duration(days: 5)),
      startTime: '1:00 PM',
      endTime: '5:00 PM',
      location: 'Adventure Park',
      category: 'Work',
      notes: 'Outdoor team activities',
    ),
    Event(
      title: 'Movie Night',
      date: now.add(const Duration(days: 6)),
      startTime: '8:00 PM',
      endTime: '11:00 PM',
      location: 'Cinema Hall',
      category: 'Social',
      notes: 'Watch the new Marvel movie',
    ),

    // Week 2 events (2)
    Event(
      title: 'Morning Yoga',
      date: now.add(const Duration(days: 7)),
      startTime: '6:30 AM',
      endTime: '7:30 AM',
      location: 'Yoga Studio',
      category: 'Personal',
      notes: 'Weekly yoga session',
    ),
    Event(
      title: 'Project Deadline',
      date: now.add(const Duration(days: 7)),
      startTime: '11:00 AM',
      endTime: '11:59 PM',
      location: 'Office',
      category: 'Work',
      notes: 'Final submission for client project',
    ),

    // Holiday event (1)
    Event(
      title: 'Weekend Getaway',
      date: now.add(const Duration(days: 10)),
      startTime: '8:00 AM',
      location: 'Beach Resort',
      category: 'Holiday',
      notes: 'Three-day beach vacation',
    ),

    // Future events (2)
    Event(
      title: 'Annual Conference',
      date: now.add(const Duration(days: 20)),
      startTime: '9:00 AM',
      endTime: '6:00 PM',
      location: 'Convention Center',
      category: 'Work',
      notes: 'Tech conference - full day event',
    ),
    Event(
      title: 'Music Concert',
      date: now.add(const Duration(days: 25)),
      startTime: '7:00 PM',
      endTime: '10:00 PM',
      location: 'Arena Stadium',
      category: 'Social',
      notes: 'Favorite band live performance',
    ),
  ];

  // Save all events
  for (var event in testEvents) {
    await StorageHelper.instance.createEvent(event);
  }
}
