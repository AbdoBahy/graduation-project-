import 'dart:convert';
import 'package:etmarn/screens/exercise/Exercise.dart';
import 'package:etmarn/screens/muscles/cubit/states.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MusclesCubit extends Cubit<MusclesStates> {
  MusclesCubit() : super(InitialState());

  static MusclesCubit get(context) => BlocProvider.of(context);
  List<List<dynamic>> allLists = [];
  List<String> muscles = [
    "abs",
    "quads",
    "lats",
    "calvs",
    "pectorals",
    "glutes",
    "hamstrings",
    "adductors",
    "triceps",
    "cardiovascular system",
    "spine",
    "upper back",
    "biceps",
    "delts",
    "forearms",
    "traps",
    "serratus anterior",
  ];
  List<dynamic> exercises = [];
  List<dynamic> abs = [];
  List<dynamic> quads = [];
  List<dynamic> lats = [];
  List<dynamic> calves = [];
  List<dynamic> pectorals = [];
  List<dynamic> glutes = [];
  List<dynamic> hamstrings = [];
  List<dynamic> adductors = [];
  List<dynamic> triceps = [];
  List<dynamic> cardiovascularSystem = [];
  List<dynamic> spine = [];
  List<dynamic> upperBack = [];
  List<dynamic> biceps = [];
  List<dynamic> delts = [];
  List<dynamic> forearms = [];
  List<dynamic> traps = [];
  List<dynamic> serratusAnterior = [];
  void readJsonFile() async {
    final String response = await rootBundle.loadString('images/data.json');
    exercises = await json.decode(response);
    exercises.forEach((element) {
      switch (element['target']) {
        case "abs":
          abs.add(element);
          break;
        case "quads":
          quads.add(element);
          break;
        case "lats":
          lats.add(element);
          break;
        case "calves":
          calves.add(element);
          break;
        case "pectorals":
          pectorals.add(element);
          break;
        case "glutes":
          glutes.add(element);
          break;
        case "hamstrings":
          hamstrings.add(element);
          break;
        case "adductors":
          adductors.add(element);
          break;
        case "triceps":
          triceps.add(element);
          break;
        case "cardiovascular system":
          cardiovascularSystem.add(element);
          break;
        case "spine":
          spine.add(element);
          break;
        case "upper back":
          upperBack.add(element);
          break;
        case "biceps":
          biceps.add(element);
          break;
        case "delts":
          delts.add(element);
          break;
        case "forearms":
          forearms.add(element);
          break;
        case "traps":
          traps.add(element);
          break;
        case "serratus anterior":
          serratusAnterior.add(element);
          break;
      }
    });
    allLists.add(abs);
    allLists.add(quads);
    allLists.add(lats);
    allLists.add(calves);
    allLists.add(pectorals);
    allLists.add(glutes);
    allLists.add(hamstrings);
    allLists.add(adductors);
    allLists.add(triceps);
    allLists.add(cardiovascularSystem);
    allLists.add(spine);
    allLists.add(upperBack);
    allLists.add(biceps);
    allLists.add(delts);
    allLists.add(forearms);
    allLists.add(traps);
    allLists.add(serratusAnterior);
    emit(GetDataState());
  }
}
