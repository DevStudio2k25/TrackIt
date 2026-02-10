import 'package:flutter/material.dart';
import 'package:trackit/models/event.dart';
import 'package:trackit/utils/storage_helper.dart';

class EventProvider with ChangeNotifier {
  List<Event> _events = [];
  DateTime _selectedDate = DateTime.now();
  int _selectedNavIndex = 0;
  bool _isLoading = false;

  List<Event> get events => _events;
  DateTime get selectedDate => _selectedDate;
  int get selectedNavIndex => _selectedNavIndex;
  bool get isLoading => _isLoading;

  List<Event> get eventsForSelectedDate {
    return _events.where((event) {
      return event.date.year == _selectedDate.year &&
          event.date.month == _selectedDate.month &&
          event.date.day == _selectedDate.day;
    }).toList();
  }

  List<Event> getEventsForDate(DateTime date) {
    return _events.where((event) {
      return event.date.year == date.year &&
          event.date.month == date.month &&
          event.date.day == date.day;
    }).toList();
  }

  Event? get nextUpcomingEvent {
    final now = DateTime.now();
    final upcomingEvents = _events
        .where((event) => event.date.isAfter(now))
        .toList();
    upcomingEvents.sort((a, b) => a.date.compareTo(b.date));
    return upcomingEvents.isNotEmpty ? upcomingEvents.first : null;
  }

  Future<void> loadEvents() async {
    _isLoading = true;
    notifyListeners();

    _events = await StorageHelper.instance.readAllEvents();
    _events.sort((a, b) => a.date.compareTo(b.date));

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadEventsForMonth(int year, int month) async {
    _isLoading = true;
    notifyListeners();

    _events = await StorageHelper.instance.getEventsByMonth(year, month);
    _events.sort((a, b) => a.date.compareTo(b.date));

    _isLoading = false;
    notifyListeners();
  }

  void setSelectedDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  void setSelectedNavIndex(int index) {
    _selectedNavIndex = index;
    notifyListeners();
  }

  Future<void> addEvent(Event event) async {
    final newEvent = await StorageHelper.instance.createEvent(event);
    _events.add(newEvent);
    _events.sort((a, b) => a.date.compareTo(b.date));
    notifyListeners();
  }

  Future<void> updateEvent(Event event) async {
    await StorageHelper.instance.updateEvent(event);
    final index = _events.indexWhere((e) => e.id == event.id);
    if (index != -1) {
      _events[index] = event;
      _events.sort((a, b) => a.date.compareTo(b.date));
      notifyListeners();
    }
  }

  Future<void> deleteEvent(int id) async {
    await StorageHelper.instance.deleteEvent(id);
    _events.removeWhere((event) => event.id == id);
    notifyListeners();
  }

  Future<void> clearAllEvents() async {
    await StorageHelper.instance.clearAll();
    _events.clear();
    notifyListeners();
  }
}
