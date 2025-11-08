import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:physio/controller/rating.dart';
import 'package:provider/provider.dart';

Future<void> doctorRating(
    BuildContext context, String name, int docid, double rating) async {
  return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
            contentPadding: const EdgeInsets.all(0),
            backgroundColor: Colors.transparent,
            content: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10)),
                child: SingleChildScrollView(
                    child: Column(children: [
                  RatingBar.builder(
                      initialRating: rating,
                      minRating: 1,
                      direction: Axis.horizontal,
                      itemCount: 5,
                      itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                      itemBuilder: (context, _) =>
                          const Icon(Icons.star, color: Colors.yellow),
                      onRatingUpdate: (rating) => context
                          .read<RatingController>()
                          .changeRating(rating)),
                  const SizedBox(height: 20),
                  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                            onTap: () => Get.back(),
                            child: const Text("Not Now",
                                style: TextStyle(color: Colors.red))),
                        InkWell(
                            onTap: () => context
                                .read<RatingController>()
                                .addRating(docid.toString(), context),
                            child: const Text("Submit",
                                style: TextStyle(color: Colors.green)))
                      ])
                ]))));
      });
}
