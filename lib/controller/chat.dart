import 'package:flutter/material.dart';
import 'package:physio/constants/urls.dart';
import 'package:physio/model/chat/chat.dart';
import 'package:physio/model/create%20chat/create_chat.dart';
import 'package:physio/services/server.dart';
import 'package:physio/utils/snackbar.dart';

class ChatController with ChangeNotifier {
  TextEditingController chatmessage = TextEditingController();

  ApiHelper apiHelper = ApiHelper();
  bool _loading = true;
  bool _listempty = false;
  bool _error = false;
  String _message = "";
  late List<ChatData> _data;

  bool get error => _error;
  bool get loading => _loading;
  bool get listenpty => _listempty;
  String get message => _message;
  List<ChatData> get data => _data;

  Future getChat(bool showloading) async {
    if (showloading) {
      _message = "";
      _loading = true;
      _error = false;
      notifyListeners();
    }
    var response = await apiHelper.getmetheod(url: AppUrls.getchat + id);
    if (response.isSuccessfull) {
      ChatModel tempdata = ChatModel.fromJson(response.data);
      if (tempdata.status == true) {
        _error = false;
        _loading = false;
        if (tempdata.Data_found == true) {
          _data = tempdata.data!;
          _listempty = false;
        } else {
          _listempty = true;
          _message = "No Data Found";
        }
      } else {
        _loading = false;
        _error = true;
        _message = tempdata.message;
      }
    } else {
      _loading = false;
      _error = true;
      _message = response.message;
    }
    notifyListeners();
  }

  String id = "";
  setDoctorMail(String e) {
    id = e;
    getChat(true);
  }

  //.................................................................Create Chat

  Future createChat(String message, String docid) async {
    if (message.trim() == "") {
    } else {
      var response = await apiHelper.postmetheod(
          url: AppUrls.createmessag,
          parameters: {"doctor_id": docid, "message": message});
      if (response.isSuccessfull) {
        CreateChatModel tempdata = CreateChatModel.fromJson(response.data);
        if (tempdata.status) {
          chatmessage.clear();
          await getChat(false);
        } else {
          errorSnackBar(message: "Unable to send message please try again");
        }
      } else {
        errorSnackBar(message: "Unable to send message please try again");
      }
    }
  }
}
