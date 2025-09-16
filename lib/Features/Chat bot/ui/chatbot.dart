// ignore_for_file: deprecated_member_use
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:unifaq/Core/theming/colors.dart';


import 'package:unifaq/Core/Networking/chat_service.dart';

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}

class ChatBotPage extends StatefulWidget {
  const ChatBotPage({super.key});

  @override
  State<ChatBotPage> createState() => _ChatBotPageState();
}

class _ChatBotPageState extends State<ChatBotPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _messageController = TextEditingController();
  final List<ChatMessage> _messages = [];
  final ScrollController _scrollController = ScrollController();

  late AnimationController _typingController;
  bool _isTyping = false;

  late final ChatService _chat;
  StreamSubscription<String>? _streamSub;
  String _streamingText = "";

  @override
  void initState() {
    super.initState();
    _chat = ChatService("ws://10.0.2.2:8000/ws");

    _typingController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);

    _addBotMessage("👋 Hi! I’m UniBot. How can I help you today?");
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _typingController.dispose();
    _streamSub?.cancel();
    super.dispose();
  }

  void _addBotMessage(String text) {
    setState(() {
      _messages.add(ChatMessage(
        text: text,
        isUser: false,
        timestamp: DateTime.now(),
      ));
    });
    _scrollToBottom();
  }

  void _addUserMessage(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(
        text: trimmed,
        isUser: true,
        timestamp: DateTime.now(),
      ));
    });
    _messageController.clear();
    _scrollToBottom();

    _sendToBackend(trimmed);
  }

  void _sendToBackend(String userMessage) {
    setState(() {
      _isTyping = true;
      _streamingText = "";
    });

    final history = _messages
        .map((m) => {
              "role": m.isUser ? "user" : "assistant",
              "content": m.text,
            })
        .toList();

    _streamSub?.cancel();
    _streamSub =
        _chat.sendAndStream(List<Map<String, String>>.from(history)).listen(
      (partial) {
        setState(() => _streamingText = partial);
        _scrollToBottom();
      },
      onError: (e) {
        setState(() {
          _isTyping = false;
        });
        _addBotMessage("⚠️ Connection error: $e");
      },
      onDone: () {
        setState(() {
          _isTyping = false;
        });
        if (_streamingText.trim().isNotEmpty) {
          _addBotMessage(_streamingText.trim());
          _streamingText = "";
        }
      },
    );
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.darkblue,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                AnimatedBuilder(
                  animation: _typingController,
                  builder: (_, __) {
                    return Container(
                      width: 40.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: PrimaryColors.mainblue
                            .withOpacity(0.2 + _typingController.value * 0.2),
                      ),
                    );
                  },
                ),
                Container(
                  width: 28.w,
                  height: 28.h,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: PrimaryColors.mainblue,
                  ),
                  child: const Icon(Icons.psychology, color: Colors.white),
                ),
              ],
            ),
            SizedBox(width: 12.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("UniBot AI",
                    style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
                Row(
                  children: [
                    Container(
                      width: 8.w,
                      height: 8.h,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: SecondaryColors.fillgreen,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Text("Online",
                        style: TextStyle(
                            fontSize: 12.sp, color: Colors.grey.shade300)),
                  ],
                )
              ],
            )
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: EdgeInsets.all(16.w),
              itemCount: _messages.length +
                  ((_isTyping || _streamingText.isNotEmpty) ? 1 : 0),
              itemBuilder: (context, index) {
                if (index < _messages.length) {
                  return _buildMessageBubble(_messages[index]);
                } else {
                  if (_streamingText.isNotEmpty) {
                    return _buildMessageBubble(ChatMessage(
                        text: _streamingText,
                        isUser: false,
                        timestamp: DateTime.now()));
                  }
                  return _buildTypingIndicator();
                }
              },
            ),
          ),
          _buildMessageInput(),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage message) {
    final bubbleColor = message.isUser
        ? PrimaryColors.mainblue
        : Colors.white.withOpacity(0.1);

    return Container(
      margin: EdgeInsets.symmetric(vertical: 6.h),
      child: Column(
        crossAxisAlignment:
            message.isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
                message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
            children: [
              if (!message.isUser)
                const CircleAvatar(
                  backgroundColor: PrimaryColors.mainblue,
                  child: Icon(Icons.psychology, color: Colors.white, size: 18),
                ),
              if (!message.isUser) SizedBox(width: 8.w),
              Flexible(
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  decoration: BoxDecoration(
                    gradient: message.isUser
                        ? const LinearGradient(
                            colors: [PrimaryColors.mainblue, PrimaryColors.mainblue80])
                        : null,
                    color: message.isUser ? null : bubbleColor,
                    borderRadius: BorderRadius.circular(20.r),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 6,
                          offset: const Offset(0, 3))
                    ],
                  ),
                  child: Text(message.text,
                      style: TextStyle(
                          fontSize: 16.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.w400)),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(
                left: message.isUser ? 0 : 48.w,
                right: message.isUser ? 8.w : 0,
                top: 4.h),
            child: Text(
              "${message.timestamp.hour}:${message.timestamp.minute.toString().padLeft(2, '0')}",
              style: TextStyle(fontSize: 11.sp, color: Colors.grey.shade400),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Row(
      children: [
        const CircleAvatar(
          backgroundColor: PrimaryColors.mainblue,
          child: Icon(Icons.psychology, color: Colors.white, size: 18),
        ),
        SizedBox(width: 8.w),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _dot(_typingController.value),
              SizedBox(width: 4.w),
              _dot(_typingController.value < 0.5 ? 0.5 : _typingController.value),
              SizedBox(width: 4.w),
              _dot(_typingController.value < 0.3 ? 0.3 : _typingController.value),
            ],
          ),
        ),
      ],
    );
  }

  Widget _dot(double opacity) => Opacity(
        opacity: opacity,
        child: Container(
          width: 8.w,
          height: 8.h,
          decoration:
              const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
        ),
      );

  Widget _buildMessageInput() {
    return SafeArea(
      child: Container(
        margin: EdgeInsets.all(12.w),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(30.r),
        ),
        child: Row(
          children: [
            Icon(Icons.add, color: Colors.white70, size: 24.sp),
            SizedBox(width: 8.w),
            Expanded(
              child: TextField(
                controller: _messageController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Type a message...",
                  hintStyle: TextStyle(color: Colors.grey.shade400),
                  border: InputBorder.none,
                ),
                onSubmitted: (v) => _addUserMessage(v),
              ),
            ),
            Icon(Icons.emoji_emotions_outlined,
                color: Colors.white70, size: 24.sp),
            SizedBox(width: 8.w),
            GestureDetector(
              onTap: () => _addUserMessage(_messageController.text),
              child: CircleAvatar(
                radius: 20.r,
                backgroundColor: PrimaryColors.mainblue,
                child: const Icon(Icons.send, color: Colors.white),
              ),
            )
          ],
        ),
      ),
    );
  }
}
