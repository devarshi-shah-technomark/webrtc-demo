// lib/features/video_call/data/services/webrtc_service.dart
import 'package:flutter_webrtc/flutter_webrtc.dart';

class WebRTCService {
  RTCPeerConnection? _peerConnection;
  MediaStream? _localStream;
  RTCVideoRenderer localRenderer = RTCVideoRenderer();
  RTCVideoRenderer remoteRenderer = RTCVideoRenderer();

  // STUN server configuration for NAT traversal
  final Map<String, dynamic> _iceServers = {
    'iceServers': [
      {'urls': 'stun:stun.l.google.com:19302'},
    ],
  };

  Future<void> initialize() async {
    await localRenderer.initialize();
    await remoteRenderer.initialize();
  }

  Future<void> connect(String meetingId) async {
    _peerConnection = await createPeerConnection(_iceServers);

    // Listen for remote tracks
    _peerConnection!.onTrack = (RTCTrackEvent event) {
      if (event.streams.isNotEmpty) {
        remoteRenderer.srcObject = event.streams[0];
      }
    };

    // Get local camera/mic stream
    _localStream = await navigator.mediaDevices.getUserMedia({
      'video': true,
      'audio': true,
    });

    // Add local stream tracks to the peer connection
    _localStream!.getTracks().forEach((track) {
      _peerConnection!.addTrack(track, _localStream!);
    });

    localRenderer.srcObject = _localStream;
  }

  // Mute/Unmute Audio
  void toggleAudio(bool isMuted) {
    _localStream?.getAudioTracks().forEach((track) {
      track.enabled = !isMuted;
    });
  }

  // Enable/Disable Video
  void toggleVideo(bool isVideoDisabled) {
    _localStream?.getVideoTracks().forEach((track) {
      track.enabled = !isVideoDisabled;
    });
  }

  // Screen Share (Platform specific)
  Future<void> startScreenShare() async {
    final mediaStream = await navigator.mediaDevices.getDisplayMedia({
      'video': true,
    });
    // Replace the video track with the screen share track
    var senderArray = await _peerConnection!.getSenders();
    var sender =  senderArray.firstWhere((sender) => sender.track?.kind == 'video');
    
    
    await sender.replaceTrack(mediaStream.getVideoTracks()[0]);
  }

  void dispose() {
    localRenderer.dispose();
    remoteRenderer.dispose();
    _localStream?.dispose();
    _peerConnection?.close();
  }
}
