import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

class Signaling {
  final String roomId;
  final RTCVideoRenderer localRenderer;
  final RTCVideoRenderer remoteRenderer;

  RTCPeerConnection? _peerConnection;
  MediaStream? _localStream;
  final _db = FirebaseFirestore.instance;

  Signaling({
    required this.roomId,
    required this.localRenderer,
    required this.remoteRenderer,
  });

  Future<void> init() async {
    await _getUserMedia();
    await _createPeerConnection();
    await _joinRoom();
  }

  Future<void> _getUserMedia() async {
    final mediaConstraints = {
      'audio': true,
      'video': {'facingMode': 'user'},
    };
    _localStream = await navigator.mediaDevices.getUserMedia(mediaConstraints);
    localRenderer.srcObject = _localStream;
  }

  Future<void> _createPeerConnection() async {
    final config = {
      'iceServers': [
        {'urls': 'stun:stun.l.google.com:19302'},
      ],
    };

    _peerConnection = await createPeerConnection(config);

    _peerConnection!.onIceCandidate = (candidate) {
      if (candidate != null) {
        _db.collection('rooms').doc(roomId).collection('candidates').add({
          'candidate': candidate.toMap(),
          'type': 'offerer',
        });
      }
    };

    _peerConnection!.onAddStream = (stream) {
      remoteRenderer.srcObject = stream;
    };

    _peerConnection!.addStream(_localStream!);
  }

  Future<void> _joinRoom() async {
    final roomRef = _db.collection('rooms').doc(roomId);
    final roomSnapshot = await roomRef.get();

    if (roomSnapshot.exists) {
      // Join as answerer
      final offer = roomSnapshot.data()!['offer'];
      await _peerConnection!.setRemoteDescription(
        RTCSessionDescription(offer['sdp'], offer['type']),
      );
      final answer = await _peerConnection!.createAnswer();
      await _peerConnection!.setLocalDescription(answer);
      await roomRef.update({'answer': answer.toMap()});
    } else {
      // Create room as offerer
      final offer = await _peerConnection!.createOffer();
      await _peerConnection!.setLocalDescription(offer);
      await roomRef.set({'offer': offer.toMap()});
    }

    // Listen for remote ICE candidates
    roomRef.collection('candidates').snapshots().listen((snapshot) {
      for (var doc in snapshot.docChanges) {
        final data = doc.doc.data();
        if (data != null && data['type'] != 'offerer') {
          _peerConnection!.addCandidate(
            RTCIceCandidate(
              data['candidate']['candidate'],
              data['candidate']['sdpMid'],
              data['candidate']['sdpMLineIndex'],
            ),
          );
        }
      }
    });
  }

  void dispose() {
    _peerConnection?.close();
    _localStream?.dispose();
  }
}
