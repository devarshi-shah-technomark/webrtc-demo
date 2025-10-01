// lib/features/video_call/presentation/screens/video_call_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:flutter_webrtc_demo/feature/video_call/data/webrtc_service.dart';
import 'package:permission_handler/permission_handler.dart';

class VideoCallScreen extends StatefulWidget {
   final String meetingId;
  const VideoCallScreen({super.key, required this.meetingId});

  @override
  _VideoCallScreenState createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen> {
  final WebRTCService _webrtcService = WebRTCService();

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  void _initialize() async {
    await _webrtcService.initialize();
    // Request permissions first
    await _handlePermissions();
    await _webrtcService.connect(widget.meetingId);
    setState(() {});
  }

  Future<void> _handlePermissions() async {
    await [Permission.camera, Permission.microphone].request();
  }

  @override
  void dispose() {
    _webrtcService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Remote Video
          Positioned.fill(child: RTCVideoView(_webrtcService.remoteRenderer)),
          // Local Video
          Positioned(
            right: 20,
            top: 20,
            child: SizedBox(
              width: 100,
              height: 150,
              child: RTCVideoView(_webrtcService.localRenderer, mirror: true),
            ),
          ),
          // Controls
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Add IconButton for Mute/Unmute, Video On/Off, Screen Share
              ],
            ),
          ),
        ],
      ),
    );
  }
}
