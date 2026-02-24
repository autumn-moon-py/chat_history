// ignore_for_file: constant_identifier_names

///消息详情
class Empty {
  final double font;
  final double groupId;
  final List<Message> message;
  final String messageFormat;
  final double messageId;
  String? messageSentType;
  final double messageSeq;
  final String messageType;
  final String postType;
  final String rawMessage;
  final double realId;
  final double selfId;
  final Sender sender;
  final String subType;
  final double time;
  final double userId;

  Empty({
    required this.font,
    required this.groupId,
    required this.message,
    required this.messageFormat,
    required this.messageId,
    required this.messageSentType,
    required this.messageSeq,
    required this.messageType,
    required this.postType,
    required this.rawMessage,
    required this.realId,
    required this.selfId,
    required this.sender,
    required this.subType,
    required this.time,
    required this.userId,
  });

  factory Empty.fromMap(Map<String, dynamic> json) => Empty(
        font: json["font"]?.toDouble(),
        groupId: json["group_id"]?.toDouble(),
        message:
            List<Message>.from(json["message"].map((x) => Message.fromMap(x))),
        messageFormat: json["message_format"],
        messageId: json["message_id"]?.toDouble(),
        messageSentType: json["message_sent_type"],
        messageSeq: json["message_seq"]?.toDouble(),
        messageType: json["message_type"],
        postType: json["post_type"],
        rawMessage: json["raw_message"],
        realId: json["real_id"]?.toDouble(),
        selfId: json["self_id"]?.toDouble(),
        sender: Sender.fromMap(json["sender"]),
        subType: json["sub_type"],
        time: json["time"]?.toDouble(),
        userId: json["user_id"]?.toDouble(),
      );

  Map<String, dynamic> toMap() => {
        "font": font,
        "group_id": groupId,
        "message": List<dynamic>.from(message.map((x) => x.toMap())),
        "message_format": messageFormat,
        "message_id": messageId,
        "message_sent_type": messageSentType,
        "message_seq": messageSeq,
        "message_type": messageType,
        "post_type": postType,
        "raw_message": rawMessage,
        "real_id": realId,
        "self_id": selfId,
        "sender": sender.toMap(),
        "sub_type": subType,
        "time": time,
        "user_id": userId,
      };
}

///文本消息
///
///艾特消息
///
///表情消息
///
///图片消息
///
///回复消息
///
///JSON消息
///
///语音消息
///
///视频消息
///
///markdown消息
class Message {
  final MessageData data;
  final MsgType type;

  Message({
    required this.data,
    required this.type,
  });

  factory Message.fromMap(Map<String, dynamic> json) => Message(
        data: MessageData.fromMap(json["data"]),
        type: typeValues.map[json["type"]] ?? MsgType.JSON,
      );

  Map<String, dynamic> toMap() => {
        "data": data.toMap(),
        "type": typeValues.reverse[type],
      };
}

class MessageData {
  final String? text;
  final String? name;
  final dynamic qq;
  final dynamic id;
  final String? file;
  final String? summary;
  final String? data;
  final String? content;

  MessageData({
    this.text,
    this.name,
    this.qq,
    this.id,
    this.file,
    this.summary,
    this.data,
    this.content,
  });

  factory MessageData.fromMap(Map<String, dynamic> json) => MessageData(
        text: json["text"],
        name: json["name"],
        qq: json["qq"],
        id: json["id"],
        file: json["file"],
        summary: json["summary"],
        data: json["data"],
        content: json["content"],
      );

  Map<String, dynamic> toMap() => {
        "text": text,
        "name": name,
        "qq": qq,
        "id": id,
        "file": file,
        "summary": summary,
        "data": data,
        "content": content,
      };
}

enum MsgType { AT, FACE, IMAGE, JSON, RECORD, REPLY, TEXT, VIDEO }

final typeValues = EnumValues({
  "at": MsgType.AT,
  "face": MsgType.FACE,
  "image": MsgType.IMAGE,
  "json": MsgType.JSON,
  "record": MsgType.RECORD,
  "reply": MsgType.REPLY,
  "text": MsgType.TEXT,
  "video": MsgType.VIDEO
});

///sender
class Sender {
  final double? age;
  final String? card;
  final String nickname;
  final Role? role;
  final Sex? sex;
  final double userId;

  Sender({
    this.age,
    this.card,
    required this.nickname,
    this.role,
    this.sex,
    required this.userId,
  });

  factory Sender.fromMap(Map<String, dynamic> json) => Sender(
        age: json["age"]?.toDouble(),
        card: json["card"],
        nickname: json["nickname"],
        role: roleValues.map[json["role"]]!,
        sex: sexValues.map[json["sex"]] ?? Sex.UNKNOWN,
        userId: json["user_id"]?.toDouble(),
      );

  Map<String, dynamic> toMap() => {
        "age": age,
        "card": card,
        "nickname": nickname,
        "role": roleValues.reverse[role],
        "sex": sexValues.reverse[sex],
        "user_id": userId,
      };
}

enum Role { ADMIN, MEMBER, OWNER }

final roleValues = EnumValues(
    {"admin": Role.ADMIN, "member": Role.MEMBER, "owner": Role.OWNER});

enum Sex { FEMALE, MALE, UNKNOWN }

final sexValues = EnumValues(
    {"female": Sex.FEMALE, "male": Sex.MALE, "unknown": Sex.UNKNOWN});

enum Status { OK }

final statusValues = EnumValues({"ok": Status.OK});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
