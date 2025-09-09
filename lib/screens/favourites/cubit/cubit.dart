import 'dart:convert';
import 'package:etmarn/screens/favourites/cubit/states.dart';
import 'package:etmarn/shared/component/components.dart';
import 'package:etmarn/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class favCubit extends Cubit<favStates> {
  favCubit() : super(InitialState());

  static favCubit get(context) => BlocProvider.of(context);

  List<Map<String, dynamic>> favList = [];
  void getFav() async {
    emit(startFeatching());
    await FirebaseFirestore.instance
        .collection('favourites')
        .doc("${FirebaseAuth.instance.currentUser!.email}")
        .collection('exercises')
        .snapshots()
        .listen((event) {
    favList = [];
      event.docs.forEach((element) async {
        favList.add(await element.data());
      });
    });
    emit(successFeatching());
  }
}
