import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trackit/models/event.dart';

class StorageHelper {
  static final StorageHelper instance = StorageHelper._init();
  static const String _eventsKey = 'events_list';

  StorageHelper._init();

  Future<List<Event>> readAllEvents() async {
    final prefs = await SharedPreferences.getInstance();
    final String? eventsJson = prefs.getString(_eventsKey);

    if (eventsJson == null) return [];

    final List<dynamic> decoded = jsonDecode(eventsJson);
    return decoded.map((json) => Event.fromMap(json)).toList();
  }

  Future<void> saveEvents(List<Event> events) async {
    final prefs = await SharedPreferences.getInstance();
    final String eventsJson = jsonEncode(events.map((e) => e.toMap()).toList());
    await prefs.setString(_eventsKey, eventsJson);
  }

  Future<Event> createEvent(Event event) async {
    final events = await readAllEvents();

    // Generate simple ID
    final int newId = events.isEmpty
        ? 1
        : events.map((e) => e.id ?? 0).reduce((a, b) => a > b ? a : b) + 1;
    final newEvent = event.copyWith(id: newId);

    events.add(newEvent);
    await saveEvents(events);

    return newEvent;
  }

  Future<Event?> readEvent(int id) async {
    final events = await readAllEvents();
    try {
      return events.firstWhere((e) => e.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<List<Event>> getEventsByDate(DateTime date) async {
    final events = await readAllEvents();
    return events.where((event) {
      return event.date.year == date.year &&
          event.date.month == date.month &&
          event.date.day == date.day;
    }).toList();
  }

  Future<List<Event>> getEventsByMonth(int year, int month) async {
    final events = await readAllEvents();
    return events.where((event) {
      return event.date.year == year && event.date.month == month;
    }).toList();
  }

  Future<void> updateEvent(Event event) async {
    final events = await readAllEvents();
    final index = events.indexWhere((e) => e.id == event.id);

    if (index != -1) {
      events[index] = event;
      await saveEvents(events);
    }
  }

  Future<void> deleteEvent(int id) async {
    final events = await readAllEvents();
    events.removeWhere((e) => e.id == id);
    await saveEvents(events);
  }

  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_eventsKey);
  }
}
