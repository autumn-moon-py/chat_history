import 'dart:io';
import 'dart:convert';

import 'models/q_chat_msg.dart';
import 'models/single_msg.dart';

Future<void> formatHistory() async {
  final basePath = "D:\\project\\qqbot\\chat_history\\assets\\";
  final res = await readJsonFile(basePath + "response.json");
  List jsonList = res['data']['messages'];
  List<Empty> msgList = [];
  for (var msg in jsonList) {
    msgList.add(Empty.fromMap(msg as Map<String, dynamic>));
  }

  List<SingleMsg> singleMsgList = [];
  for (var msg in msgList) {
    final name = msg.sender.nickname;
    final contentList = msg.message;
    for (var item in contentList) {
      final content = item.data.text ?? "";
      final type = item.type;
      if (content.isEmpty) {
        continue;
      }
      final model = SingleMsg(type: type, sender: name, content: content);
      singleMsgList.add(model);
    }
  }

  writeTxtFile(
    "${basePath}msg.txt",
    singleMsgList.map((m) => "<${m.sender}>: ${m.content}").join("\n"),
  );
}

Future<Map<String, dynamic>> readJsonFile(String filePath) async {
  try {
    final file = File(filePath);
    if (!await file.exists()) {
      throw Exception('文件不存在: $filePath');
    }
    final contents = await file.readAsString();
    final jsonData = jsonDecode(contents) as Map<String, dynamic>;
    return jsonData;
  } on FormatException catch (e) {
    throw Exception('JSON 解析失败: ${e.message}');
  } on IOException catch (e) {
    throw Exception('IO 错误: ${e.toString()}');
  }
}

Future<void> writeTxtFile(String filePath, String content) async {
  final file = File.fromUri(Uri.file(filePath));
  if (!await file.exists()) {
    await file.create(recursive: true);
  }
  await file.writeAsString(content);
}
