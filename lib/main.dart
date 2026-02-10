import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trackit/utils/event_provider.dart';
import 'package:trackit/utils/test_data.dart';
import 'screens/main_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Add test events on first run
  await addTestEvents();

  runApp(const TrackItApp());
}

class TrackItApp extends StatelessWidget {
  const TrackItApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => EventProvider()..loadEvents(),
      child: MaterialApp(
        title: 'TrackIt - Smart Calendar',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF130b1c),
          primaryColor: const Color(0xFF7f0df2),
          fontFamily: 'Manrope',
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFF7f0df2),
            secondary: Color(0xFF4f46e5),
            surface: Color(0xFF1e142d),
          ),
        ),
        home: const MainScreen(),
      ),
    );
  }
}
