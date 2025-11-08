import 'package:flutter/material.dart';

Widget closebutton({required Function ontap}) => Positioned(
    top: 0,
    right: 10,
    child: InkWell(
      onTap: () => ontap(),
      child: Container(
          decoration: const BoxDecoration(
              color: Color(0xffff0000), shape: BoxShape.circle),
          margin: const EdgeInsets.only(left: 3.0),
          padding: const EdgeInsets.all(2),
          child: const Icon(Icons.clear, color: Colors.white, size: 18)),
    ));
