import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dashboard.dart';
import 'account.dart';
import 'activity.dart';
import 'singlemap.dart';
import 'ridedetails.dart';
import 'profile.dart';
import 'contactus.dart';
import 'sharedmap.dart';
import 'carselect.dart';
import 'joinshared.dart';
import 'trackride.dart';

void main() {
  // Configure status bar to be visible
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // Transparent status bar
      statusBarIconBrightness: Brightness.light, // White icons for dark background
      statusBarBrightness: Brightness.dark, // For iOS
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CampCon',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        // Ensure status bar is visible in theme
        appBarTheme: const AppBarTheme(
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
            statusBarBrightness: Brightness.dark,
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardScreen(),
        '/account': (context) => const AccountScreen(),
        '/activity': (context) => const ActivityScreen(),
        '/map': (context) => const MapRouteScreen(),
        '/ridedetails': (context) => const RideDetailsScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/contact': (context) => const ContactUsScreen(),
        '/sharedmap': (context) => const SharedMapScreen(),
        '/sharedcarselect': (context) => const BookSharedRideScreen(),
        '/joinshared': (context) => const JoinSharedRideScreen(),
        '/trackride': (context) => const RideTrackingScreen(),
      },
    );
  }
}
