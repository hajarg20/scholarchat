import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:meta/meta.dart';
import 'package:scholarchat/constans.dart';
import 'package:scholarchat/models/message.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());

  CollectionReference messages = FirebaseFirestore.instance.collection(
    kMessageCollection,
  );

  void SendMessage({required String message, required String email}) {
    messages.add({Kmessage: message, KcreatedAt: DateTime.now(), 'id': email});
  }

  void GetMessaes() {
    messages.orderBy(KcreatedAt, descending: true).snapshots().listen((event) {
      List<Message> messagelist = [];
      for (var doc in event.docs) {
        messagelist.add(Message.fromJson(doc));
      }
      emit(ChatSucess(messages: messagelist));
    });
  }
}
