import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:etmarn/screens/search/cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchCubit extends Cubit<SearchStates> {
  SearchCubit() : super(SearchInitialSatate());

  static SearchCubit get(context) => BlocProvider.of(context);
  List<dynamic> exercises = [];
  void readJsonFile() async {
    final String response = await rootBundle.loadString('images/data.json');
    exercises = await json.decode(response);
    emit(SearchGetDataSatate());
  }

  List<dynamic> result = [];
  List<dynamic> search(String title) {
    result = [];
    // title = 'ez';
    emit(SearchLoadingSatate());
    exercises.forEach((element) {
      String name = element['name'].toString().toLowerCase();
      if (name.contains(title.toLowerCase())) {
        result.add(element);
      }
    });
    emit(SearchSuccessSatate());
    return result;
  }
}
