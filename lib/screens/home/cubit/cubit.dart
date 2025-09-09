import 'dart:convert';

import 'package:etmarn/screens/favourites/favourites.dart';
import 'package:etmarn/screens/home/cubit/states.dart';
import 'package:etmarn/screens/muscles/muscles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../all_exercises/all_exercises.dart';
import '../../body_parts/body_parts.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(InitialState());

  static HomeCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;

  List<Widget> bottomScreens = [
    AllExercises(),
    BodyParts(),
    Muscles(),
    Favourites(),
  ];

  void changeBottom(int index) {
    currentIndex = index;
    emit(ChangeBottomNavState());
  }

}
