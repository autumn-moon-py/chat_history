获取指定群历史消息记录

启动NapCat.Shell/launcher-win10.bat,扫码登录

1.手动
在控制台找到webui的入口,左边菜单选择接口调试
找到get_group_msg_history的API,参数count填999999999,group_id填对应Q群
将响应体json保存在assets目录下,重命名为response.json

2.接口请求
post
http://127.0.0.1:3000/get_group_msg_history
{
  "group_id": "1078949218",
  "message_seq": 0,
  "count": 9999999999
}
将响应体json保存在assets目录下,重命名为response.json

运行bin/main.dart
结果输出在assets/msg.txt中