import 'package:flutter/material.dart';
import 'package:track_it/presentation/trakit_home_page.dart';
import 'package:track_it/services/hive_services.dart';

void main() async {
   try {
    final hiveService = HiveService();
    print('Initializing Hive...');
    await hiveService.initHive();
    print('Hive initialized successfully: ${hiveService.isInitialized}');
    
    runApp(MyApp(hiveService: hiveService));
  } catch (e) {
    print('Failed to initialize app: $e');
   
  }
}

class MyApp extends StatelessWidget {
  final HiveService hiveService;

  const MyApp({super.key, required this.hiveService});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Track iT',
        home: TrakitHomePage(hiveService: hiveService));
  }
}
