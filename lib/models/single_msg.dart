import 'q_chat_msg.dart';

class SingleMsg {
  final String sender;
  final String content;
  final MsgType type;
  SingleMsg({required this.sender, required this.content, required this.type});
}
