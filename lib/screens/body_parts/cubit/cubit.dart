import 'dart:convert';

import 'package:etmarn/screens/body_parts/cubit/states.dart';
import 'package:etmarn/screens/exercise/Exercise.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BodyPartsCubit extends Cubit<BodyPartsStates> {
  BodyPartsCubit() : super(InitialState());

  static BodyPartsCubit get(context) => BlocProvider.of(context);
  List<List<dynamic>> allLists = [];
  List<String> bodyParts = [
    "waist",
    "back",
    "chest",
    "upper legs",
    "upper arms",
    "lower legs",
    "lower arms",
    "cardio",
    "shoulders"
  ];
  List<dynamic> exercises = [];
  List<dynamic> waist = [];
  List<dynamic> back = [];
  List<dynamic> chest = [];
  List<dynamic> upperLegs = [];
  List<dynamic> lowerLegs = [];
  List<dynamic> upperArms = [];
  List<dynamic> lowerArms = [];
  List<dynamic> cardio = [];
  List<dynamic> shoulders = [];
  void readJsonFile() async {
    final String response = await rootBundle.loadString('images/data.json');
    exercises = await json.decode(response);
    exercises.forEach((element) {
      switch (element['bodyPart']) {
        case "waist":
          waist.add(element);
          break;
        case "back":
          back.add(element);
          break;
        case "chest":
          chest.add(element);
          break;
        case "upper legs":
          upperLegs.add(element);
          break;
        case "lower legs":
          lowerLegs.add(element);
          break;
        case "upper arms":
          upperArms.add(element);
          break;
        case "lower arms":
          lowerArms.add(element);
          break;
        case "cardio":
          cardio.add(element);
          break;
        case "shoulders":
          shoulders.add(element);
          break;
      }
    });
    allLists.add(waist);
    allLists.add(back);
    allLists.add(chest);
    allLists.add(upperLegs);
    allLists.add(upperArms);
    allLists.add(lowerLegs);
    allLists.add(lowerArms);
    allLists.add(cardio);
    allLists.add(shoulders);
    emit(GetDataState());
  }
}
