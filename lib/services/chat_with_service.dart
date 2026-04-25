import 'dart:async';
import 'dart:convert';

import 'package:web_socket_client/web_socket_client.dart';

//singleton class
class ChatWebService {
  static final _instance = ChatWebService._internal();
  WebSocket? _socket;
  factory ChatWebService() => _instance;
  ChatWebService._internal();

  final _searchResultController =
      StreamController<Map<String, dynamic>>();
  final _contentController = StreamController<Map<String, dynamic>>();

  Stream<Map<String, dynamic>> get searchController =>
      _searchResultController.stream;

  Stream<Map<String, dynamic>> get contentController =>
      _contentController.stream;

  void connect() {
    _socket = WebSocket(Uri.parse("ws://localhost:8000/ws/chat"));

    _socket!.messages.listen((messsage) {
      final data = json.decode(messsage);
      print(data["type"]);
      if (data["type"] == "search_result") {
        _searchResultController.add(data);
      } else if (data["type"] == "content") {
        _contentController.add(data);
      }
    });
  }

  void chat(String query) {
    if (_socket == null) {
      print("Socket is null");
    }
    print(_socket);
    _socket!.send(json.encode({"query": query}));
  }
}
