import 'package:socket_io_client/socket_io_client.dart' as io;

class SocketClient {
  io.Socket? socket;

  // Private constructor to prevent external instantiation
  SocketClient._privateConstructor() {
    socket = io.io(
      'http://192.168.29.92:3000', // server ip
      io.OptionBuilder().setTransports(['websocket']).setExtraHeaders({
        'foo': 'bar',
      }).build(),
    );

    _initSocketListeners();
    socket!.connect();
  }

  // The single, static instance of the class
  static final SocketClient _instance = SocketClient._privateConstructor();

  // Factory constructor to return the same instance every time
  factory SocketClient() {
    return _instance;
  }

  // A getter for the instance, following common Dart convention
  static SocketClient get instance => _instance;

  void _initSocketListeners() {
    socket!.onConnect((_) {
      print('Socket connected successfully');
    });

    socket!.onDisconnect((_) {
      print('Socket disconnected');
    });

    socket!.onConnectError((err) {
      print('Socket connection error: $err');
    });

    // Handle other events as needed
    // socket!.on('event', (data) => print(data));
  }

  // A method to manually disconnect the socket
  void disconnect() {
    socket?.disconnect();
    socket?.dispose();
  }
}
