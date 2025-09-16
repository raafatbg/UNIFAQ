// lib/core/chat_service.dart
import 'dart:async';
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';

class ChatService {
  final Uri wsUri;
  ChatService(String wsUrl) : wsUri = Uri.parse(wsUrl);

  /// Open a fresh WS connection for each request and stream the reply.
  Stream<String> sendAndStream(List<Map<String, String>> messages) {
    final channel = WebSocketChannel.connect(wsUri); // NEW channel each call
    final controller = StreamController<String>();
    String buffer = "";

    // Send the payload
    channel.sink.add(jsonEncode({"messages": messages}));

    // Listen for streamed chunks
    final sub = channel.stream.listen((event) {
      try {
        final Map data = jsonDecode(event);
        switch (data["type"]) {
          case "start":
            // typing indicator trigger if you want
            break;
          case "delta":
            final piece = (data["text"] ?? "") as String;
            buffer += piece;
            controller.add(buffer);
            break;
          case "end":
            controller.close();
            break;
        }
      } catch (_) {
        // Server sent non-JSON; still append
        buffer += event.toString();
        controller.add(buffer);
      }
    }, onError: (e) {
      controller.addError(e);
      controller.close();
    }, onDone: () {
      if (!controller.isClosed) controller.close();
    });

    // Ensure the underlying socket closes when we finish/cancel
    controller.onCancel = () async {
      await sub.cancel();
      await channel.sink.close();
    };

    // The socket will be closed in onCancel; no need for onClose as StreamController does not support it.

    return controller.stream;
  }
}
