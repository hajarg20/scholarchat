import 'package:scholarchat/constans.dart';

class Message {
  final String? message;
  final String? id;
  Message(this.message, this.id);

  factory Message.fromJson(jsondata) {
    return Message(jsondata[Kmessage] as String?, jsondata['id'] as String?);
  }
}
