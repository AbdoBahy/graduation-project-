import 'dart:convert';
import 'package:etmarn/screens/exercise/cubit/states.dart';
import 'package:etmarn/shared/component/components.dart';
import 'package:etmarn/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ExerciseCubit extends Cubit<ExerciseStates> {
  ExerciseCubit() : super(InitialState());

  static ExerciseCubit get(context) => BlocProvider.of(context);
  var favicon = Icons.favorite;
  var favourite;
  var favourites;
    Color floatingColor= Colors.red;

  void chnageFav(exercise) async {
    favourites = FirebaseFirestore.instance
        .collection('favourites')
        .doc("${FirebaseAuth.instance.currentUser!.email}")
        .collection("exercises")
        .doc('${exercise['id']}')
        .get()
        .then((value) => {
              if (!value.exists)
                {
                  favourite = FirebaseFirestore.instance
                      .collection('favourites')
                      .doc("${FirebaseAuth.instance.currentUser!.email}")
                      .collection("exercises")
                      .doc('${exercise['id']}')
                      .set(exercise)
                      .then((value) => {
                            showToast(
                                message: "Added successfuly. Another tap to remove",
                                state: ToastState.SUCCESS),
                            emit(ChangeFloatingColorSuccess())
                          })}
              else{
                  favourite = FirebaseFirestore.instance
                      .collection('favourites')
                      .doc("${FirebaseAuth.instance.currentUser!.email}")
                      .collection("exercises")
                      .doc('${exercise['id']}')
                      .delete()
                      .then((value) => {
                            showToast(
                                message: "Deleted successfuly. Another tap to add",
                                state: ToastState.SUCCESS),
                            emit(ChangeFloatingColorSuccess())
                          })
                }
            });
  }
}
