// lib/core/navigation/app_router.dart
import 'package:flutter_webrtc_demo/feature/Auth/presantation/login_screen.dart';
import 'package:flutter_webrtc_demo/feature/user_list/presantation/user_list_screen.dart';
import 'package:flutter_webrtc_demo/feature/video_call/presantation/video_call_screen.dart';
import 'package:go_router/go_router.dart';
// ... import screens

final appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(
      path: '/users',
      builder: (context, state) => const UserListScreen(),
    ),
    GoRoute(
      path: '/call/:meetingId', // Example with a parameter
      builder: (context, state) {
        final meetingId = state.pathParameters['meetingId']!;
        return VideoCallScreen(meetingId: meetingId);
      },
    ),
  ],
);
