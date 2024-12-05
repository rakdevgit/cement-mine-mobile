// import 'package:flutter/material.dart';
// import 'package:socket_io_client/socket_io_client.dart' as IO;

// class SocketService {
//   IO.Socket? socket;

//   void initializeSocket() {
//     socket = IO.io('http://192.168.29.83:8004', <String, dynamic>{
//       'transports': ['websocket'],
//       'autoConnect': true,
//     });

//     socket?.on('connect', (_) {
//       print('Connected to socket server');
//     });

//     socket?.on('disconnect', (_) {
//       print('Disconnected from socket server');
//     });

//     socket?.on('error', (data) {
//       print('Socket error: $data');
//     });

//     socket?.connect();
//   }

//   void emitEvent(String event, dynamic data) {
//     socket?.emit(event, data);
//   }

//   void onEvent(String event, Function(dynamic) callback) {
//     socket?.on(event, callback);
//   }

//   void dispose() {
//     socket?.dispose();
//   }
// }

import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class SocketService {
  IO.Socket? socket;

  void initializeSocket() {
    socket = IO.io('http://192.168.29.83:8004', <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': true,
      // 'reconnection': true,
    });

    socket?.on('connect', (_) {
      print('Connected to socket server');
    });

    // socket?.on('disconnect', (_) {
    //   print('Disconnected from socket server');
    // });

    socket?.on('connect_error', (data) {
      print('Connect error: $data');
    });

    socket?.on('connect_timeout', (data) {
      print('Connect timeout: $data');
    });

    socket?.on('error', (data) {
      print('Socket error: $data');
    });

    socket?.on('reconnect_attempt', (data) {
      print('Reconnect attempt: $data');
    });

    socket?.on('reconnect_failed', (data) {
      print('Reconnect failed: $data');
    });

    socket?.connect();
  }

  void emitEvent(String event, dynamic data) {
    socket?.emit(event, data);
  }

  void onEvent(String event, Function(dynamic) callback) {
    socket?.on(event, callback);
  }

  void dispose() {
    socket?.dispose();
  }
}
