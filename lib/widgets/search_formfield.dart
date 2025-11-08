import 'dart:async';
import 'package:flutter/material.dart';
import 'package:physio/constants/colors.dart';
import 'package:physio/controller/doctorslist.dart';
import 'package:provider/provider.dart';

class SearchFormField extends StatelessWidget {
  const SearchFormField({super.key});

  @override
  Widget build(BuildContext context) {
    Timer? debounce;
    return TextField(
        keyboardType: TextInputType.multiline,
        style: const TextStyle(fontSize: 15, decorationThickness: 0),
        cursorColor: AppColors.black,
        onChanged: (data) {
          context.read<DoctorsListController>().changeToolTipShow();
          if (debounce?.isActive ?? false) {
            debounce!.cancel();
          }
          debounce = Timer(const Duration(milliseconds: 1), () {
            context.read<DoctorsListController>().changeSearchData(data);
          });
        },
        decoration: InputDecoration(
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide:
                    const BorderSide(color: AppColors.lightgreen, width: 2)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide:
                    const BorderSide(color: AppColors.lightgreen, width: 2)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 5),
            isDense: true,
            hintText: 'Search by speciality or clinic name',
            hintStyle: const TextStyle(color: Colors.black26, fontSize: 15),
            prefixIcon: Container(
                padding: const EdgeInsets.all(15),
                width: 15,
                child: const Icon(Icons.search))));
  }
}
