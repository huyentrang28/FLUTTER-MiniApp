import 'package:flutter/material.dart';
import '../models/message.dart';
import '../widgets/message_bubble.dart';

class ChatScreen extends StatefulWidget {
  final String chatTitle;
  final String otherPersonName;

  const ChatScreen({
    Key? key,
    required this.chatTitle,
    required this.otherPersonName,
  }) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Message> _messages = [];
  bool _isTyping = false;
  bool _showEmojiPicker = false;

  @override
  void initState() {
    super.initState();
    _loadSampleMessages();
  }

  void _loadSampleMessages() {
    final sampleMessages = [
      Message(
        id: '1',
        text: 'Xin chào! Bạn có khỏe không?',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        isMe: false,
        senderName: widget.otherPersonName,
        avatarUrl: null,
      ),
      Message(
        id: '2',
        text: 'Chào bạn! Tôi khỏe, cảm ơn bạn đã hỏi thăm.',
        timestamp: DateTime.now().subtract(const Duration(hours: 2, minutes: 1)),
        isMe: true,
        senderName: 'Me',
      ),
      Message(
        id: '3',
        text: 'Hôm nay thời tiết đẹp quá nhỉ?',
        timestamp: DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
        isMe: false,
        senderName: widget.otherPersonName,
      ),
      Message(
        id: '4',
        text: 'Đúng rồi! Mình cũng thấy vậy. Bạn có kế hoạch gì cho cuối tuần không?',
        timestamp: DateTime.now().subtract(const Duration(hours: 1, minutes: 25)),
        isMe: true,
        senderName: 'Me',
      ),
      Message(
        id: '5',
        text: 'Mình định đi picnic với gia đình. Còn bạn thì sao?',
        timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
        isMe: false,
        senderName: widget.otherPersonName,
      ),
      Message(
        id: '6',
        text: 'Tuyệt vời! Mình sẽ ở nhà đọc sách và nghỉ ngơi.',
        timestamp: DateTime.now().subtract(const Duration(minutes: 25)),
        isMe: true,
        senderName: 'Me',
      ),
    ];

    setState(() {
      _messages.addAll(sampleMessages);
    });

    // Scroll to bottom after loading messages
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isNotEmpty) {
      final newMessage = Message(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: text,
        timestamp: DateTime.now(),
        isMe: true,
        senderName: 'Me',
        status: MessageStatus.sending,
      );

      setState(() {
        _messages.add(newMessage);
        _isTyping = true;
      });

      _messageController.clear();
      _scrollToBottom();

      // Update message status to sent
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          setState(() {
            final messageIndex = _messages.indexWhere((m) => m.id == newMessage.id);
            if (messageIndex != -1) {
              _messages[messageIndex] = Message(
                id: _messages[messageIndex].id,
                text: _messages[messageIndex].text,
                timestamp: _messages[messageIndex].timestamp,
                isMe: _messages[messageIndex].isMe,
                senderName: _messages[messageIndex].senderName,
                status: MessageStatus.sent,
              );
            }
          });
        }
      });

      // Simulate typing indicator
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          setState(() {
            _isTyping = false;
          });
        }
      });

      // Simulate reply after 3 seconds
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          final replyMessage = Message(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            text: _generateReply(text),
            timestamp: DateTime.now(),
            isMe: false,
            senderName: widget.otherPersonName,
            status: MessageStatus.delivered,
          );

          setState(() {
            _messages.add(replyMessage);
          });
          _scrollToBottom();
        }
      });
    }
  }

  String _generateReply(String originalText) {
    final replies = [
      'Thật thú vị!',
      'Mình hiểu rồi.',
      'Cảm ơn bạn đã chia sẻ!',
      'Đúng vậy!',
      'Mình đồng ý với bạn.',
      'Tuyệt vời!',
      'Thật tuyệt!',
      'Mình cũng nghĩ vậy.',
    ];
    return replies[DateTime.now().millisecondsSinceEpoch % replies.length];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.blue[600],
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: Colors.white,
              child: Text(
                widget.otherPersonName.isNotEmpty
                    ? widget.otherPersonName[0].toUpperCase()
                    : '?',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[600],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.chatTitle,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Đang hoạt động',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.videocam, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.call, color: Colors.white),
            onPressed: () {},
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onSelected: (value) {},
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'info',
                child: Text('Thông tin'),
              ),
              const PopupMenuItem(
                value: 'search',
                child: Text('Tìm kiếm'),
              ),
              const PopupMenuItem(
                value: 'media',
                child: Text('Phương tiện'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length && _isTyping) {
                  return _buildTypingIndicator();
                }
                return MessageBubble(message: _messages[index]);
              },
            ),
          ),
          if (_showEmojiPicker) _buildEmojiPicker(),
          _buildMessageInput(),
        ],
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.attach_file, color: Colors.grey[600]),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(
              _showEmojiPicker ? Icons.keyboard : Icons.emoji_emotions,
              color: Colors.grey[600],
            ),
            onPressed: () {
              setState(() {
                _showEmojiPicker = !_showEmojiPicker;
              });
            },
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(25),
              ),
              child: TextField(
                controller: _messageController,
                decoration: InputDecoration(
                  hintText: 'Nhập tin nhắn...',
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
                maxLines: null,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _sendMessage(),
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: _sendMessage,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue[600],
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.send,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: Colors.grey[300],
            child: Text(
              widget.otherPersonName.isNotEmpty
                  ? widget.otherPersonName[0].toUpperCase()
                  : '?',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(4),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTypingDots(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypingDots() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildAnimatedDot(0),
        const SizedBox(width: 4),
        _buildAnimatedDot(1),
        const SizedBox(width: 4),
        _buildAnimatedDot(2),
      ],
    );
  }

  Widget _buildAnimatedDot(int index) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 600),
      builder: (context, value, child) {
        return Transform.scale(
          scale: 0.5 + (0.5 * (1 + (value * 2 - 1).abs())),
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: Colors.grey[600],
              shape: BoxShape.circle,
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmojiPicker() {
    final emojis = [
      '😀', '😃', '😄', '😁', '😆', '😅', '😂', '🤣',
      '😊', '😇', '🙂', '🙃', '😉', '😌', '😍', '🥰',
      '😘', '😗', '😙', '😚', '😋', '😛', '😝', '😜',
      '🤪', '🤨', '🧐', '🤓', '😎', '🤩', '🥳', '😏',
      '😒', '😞', '😔', '😟', '😕', '🙁', '☹️', '😣',
      '😖', '😫', '😩', '🥺', '😢', '😭', '😤', '😠',
      '😡', '🤬', '🤯', '😳', '🥵', '🥶', '😱', '😨',
      '😰', '😥', '😓', '🤗', '🤔', '🤭', '🤫', '🤥',
      '😶', '😐', '😑', '😬', '🙄', '😯', '😦', '😧',
      '😮', '😲', '🥱', '😴', '🤤', '😪', '😵', '🤐',
      '🥴', '🤢', '🤮', '🤧', '😷', '🤒', '🤕', '🤑',
      '🤠', '😈', '👿', '👹', '👺', '🤡', '💩', '👻',
      '💀', '☠️', '👽', '👾', '🤖', '🎃', '😺', '😸',
      '😹', '😻', '😼', '😽', '🙀', '😿', '😾', '👶',
      '🧒', '👦', '👧', '🧑', '👨', '👩', '🧓', '👴',
      '👵', '👱', '🧔', '👲', '👳', '👮', '👷', '💂',
      '🕵️', '👩‍⚕️', '👨‍⚕️', '👩‍🌾', '👨‍🌾', '👩‍🍳', '👨‍🍳', '👩‍🎓',
      '👨‍🎓', '👩‍🎤', '👨‍🎤', '👩‍🏫', '👨‍🏫', '👩‍🏭', '👨‍🏭', '👩‍💻',
      '👨‍💻', '👩‍💼', '👨‍💼', '👩‍🔧', '👨‍🔧', '👩‍🔬', '👨‍🔬', '👩‍🎨',
      '👨‍🎨', '👩‍🚒', '👨‍🚒', '👩‍✈️', '👨‍✈️', '👩‍🚀', '👨‍🚀', '👩‍⚖️',
      '👨‍⚖️', '👰', '🤵', '👸', '🤴', '🦸', '🦹', '🤶',
      '🎅', '🧙', '🧚', '🧛', '🧜', '🧝', '🧞', '🧟',
      '💆', '💇', '🚶', '🏃', '💃', '🕺', '👯', '🧘',
      '🛀', '🛌', '👭', '👫', '👬', '💏', '💑', '👪',
      '🗣️', '👤', '👥', '👣', '🐶', '🐱', '🐭', '🐹',
      '🐰', '🦊', '🐻', '🐼', '🐨', '🐯', '🦁', '🐮',
      '🐷', '🐸', '🐵', '🙈', '🙉', '🙊', '🐒', '🦍',
      '🦧', '🐕', '🐩', '🐺', '🦊', '🦝', '🐱', '🦁',
      '🐯', '🐅', '🐆', '🐴', '🐎', '🦄', '🦓', '🦌',
      '🐂', '🐃', '🐄', '🐷', '🐖', '🐗', '🐽', '🐏',
      '🐑', '🐐', '🐪', '🐫', '🦙', '🦒', '🐘', '🦏',
      '🦛', '🐭', '🐁', '🐀', '🐹', '🐰', '🐇', '🐿️',
      '🦔', '🦇', '🐻', '🐨', '🐼', '🦥', '🦦', '🦨',
      '🦘', '🦡', '🐾', '🦃', '🐔', '🐓', '🐣', '🐤',
      '🐥', '🐦', '🐧', '🕊️', '🦅', '🦆', '🦉', '🦇',
      '🐺', '🐗', '🐴', '🦄', '🐝', '🐛', '🦋', '🐌',
      '🐞', '🐜', '🦟', '🦗', '🕷️', '🕸️', '🦂', '🐢',
      '🐍', '🦎', '🦖', '🦕', '🐙', '🦑', '🦐', '🦞',
      '🦀', '🐡', '🐠', '🐟', '🐬', '🐳', '🐋', '🦈',
      '🐊', '🐅', '🐆', '🦓', '🦍', '🐘', '🦏', '🦛',
      '🐪', '🐫', '🦙', '🦒', '🐃', '🐂', '🐄', '🐎',
      '🐖', '🐏', '🐑', '🐐', '🦌', '🐕', '🐩', '🐈',
      '🐓', '🦃', '🦚', '🦜', '🦢', '🦩', '🕊️', '🐇',
      '🐁', '🐀', '🐿️', '🦔', '🐾', '🐉', '🐲', '🌵',
      '🎄', '🌲', '🌳', '🌴', '🌱', '🌿', '☘️', '🍀',
      '🎍', '🎋', '🍃', '🍂', '🍁', '🍄', '🐚', '🌾',
      '💐', '🌷', '🌹', '🥀', '🌺', '🌸', '🌼', '🌻',
      '🌞', '🌝', '🌛', '🌜', '🌚', '🌕', '🌖', '🌗',
      '🌘', '🌑', '🌒', '🌓', '🌔', '🌙', '⭐', '🌟',
      '💫', '✨', '☄️', '☀️', '🌤️', '⛅', '🌥️', '☁️',
      '🌦️', '🌧️', '⛈️', '🌩️', '🌨️', '❄️', '☃️', '⛄',
      '🌬️', '💨', '💧', '💦', '☔', '☂️', '🌊', '🌫️',
    ];

    return Container(
      height: 250,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        border: Border(
          top: BorderSide(color: Colors.grey[300]!),
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Text(
                  'Emoji',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700],
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    setState(() {
                      _showEmojiPicker = false;
                    });
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 8,
                childAspectRatio: 1,
              ),
              itemCount: emojis.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    _messageController.text += emojis[index];
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.transparent,
                    ),
                    child: Center(
                      child: Text(
                        emojis[index],
                        style: const TextStyle(fontSize: 24),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}
