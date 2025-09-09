import 'dart:convert';
import 'package:etmarn/screens/all_exercises/cubit/states.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllCubit extends Cubit<AllStates> {
  AllCubit() : super(InitialState());

  static AllCubit get(context) => BlocProvider.of(context);
  List<dynamic> exercises = [];
  void readJsonFile() async {
    final String response = await rootBundle.loadString('images/data.json');
    exercises = await json.decode(response);
    emit(GetDataState());
    
  }
}
