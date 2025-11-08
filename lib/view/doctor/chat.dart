import 'dart:async';

import 'package:flutter/material.dart';
import 'package:physio/constants/colors.dart';
import 'package:physio/controller/chat.dart';
import 'package:physio/utils/error_screen.dart';
import 'package:physio/utils/loading.dart';
import 'package:physio/widgets/p_appbar.dart';
import 'package:provider/provider.dart';

class Chat extends StatelessWidget {
  ScrollController scrollController = ScrollController();
  final int docid;
  Chat({super.key, required this.docid});

  @override
  Widget build(BuildContext context) {
    var controller = context.watch<ChatController>();
    return Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        backgroundColor: AppColors.white,
        appBar: pAppbar("Messages", true),
        body: Builder(builder: (_) {
          if (controller.loading) {
            return const PLoading();
          } else if (controller.error) {
            return ErrorScreen(message: controller.message);
          } else if (controller.listenpty) {
            ErrorScreen(message: controller.message);
          }
          return Column(children: [
            Expanded(
                child: ListView.builder(
                    controller: scrollController,
                    itemCount: controller.data.length,
                    shrinkWrap: true,
                    padding: const EdgeInsets.only(top: 10, bottom: 10),
                    itemBuilder: (context, index) {
                      return Container(
                          padding: const EdgeInsets.only(
                              left: 14, right: 14, top: 10, bottom: 10),
                          child: Align(
                              alignment:
                                  ((controller.data[index].sendByPatient == 0)
                                      ? Alignment.topLeft
                                      : Alignment.topRight),
                              child: Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: (controller
                                                  .data[index].sendByPatient ==
                                              0
                                          ? Colors.grey.shade200
                                          : AppColors.lightgreen)),
                                  padding: const EdgeInsets.all(16),
                                  child: Text(controller.data[index].message,
                                      style: const TextStyle(fontSize: 15)))));
                    })),
            const SizedBox(height: 60)
          ]);
        }),
        floatingActionButton: Container(
            color: Colors.white,
            child: Padding(
                padding: const EdgeInsets.fromLTRB(15, 10, 15, 0),
                child: Row(children: [
                  InkWell(
                      onTap: () {
                        controller.getChat(false);
                        scrollDown();
                      },
                      child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                              color: AppColors.lightgreen,
                              borderRadius: BorderRadius.circular(50)),
                          child:
                              const Icon(Icons.refresh, color: Colors.white))),
                  const SizedBox(width: 10),
                  Expanded(
                      child: Container(
                    padding: const EdgeInsets.only(left: 10),
                    decoration: BoxDecoration(
                        border: Border.all(color: AppColors.lightgreen),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(15))),
                    child: TextField(
                        controller: controller.chatmessage,
                        decoration: const InputDecoration(
                            hintText: "Write message...",
                            hintStyle: TextStyle(color: Colors.black54),
                            border: InputBorder.none)),
                  )),
                  const SizedBox(width: 10),
                  InkWell(
                      onTap: () async {
                        await controller.createChat(
                            controller.chatmessage.text, docid.toString());
                        scrollDown();
                      },
                      child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                              color: AppColors.lightgreen,
                              borderRadius: BorderRadius.circular(50)),
                          child: const Icon(Icons.send, color: Colors.white)))
                ]))));
  }

  scrollDown() async {
    Timer(
        const Duration(seconds: 1),
        () =>
            scrollController.jumpTo(scrollController.position.maxScrollExtent));
  }
}
