/*import 'package:flutter/material.dart';

class MqttService  extends ChangeNotifier{
  late MqttServerClient client;
  final List<Map<String, dynamic>> messages = [];

  MqttService() {
    final clientId = 'flutter_${DateTime.now().millisecondsSinceEpoch}';
    client = MqttServerClient('broker.hivemq.com', clientId);
    client.logging(on: false);
    client.keepAlivePeriod = 20;
    client.onDisconnected = _onDisconnected;
    client.onConnected = _onConnected;
  }

  
}*/
