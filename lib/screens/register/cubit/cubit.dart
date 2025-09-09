import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:etmarn/screens/login/login_screen.dart';
import 'package:etmarn/screens/register/cubit/states.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../shared/component/components.dart';

class RegisterCubit extends Cubit<RegisterStates> {
  RegisterCubit() : super(RegisterInitialSatate());
  static RegisterCubit get(context) => BlocProvider.of(context);

  Future<void> userRegister(
      {required String emailAddress,
      required String password,
      required String name,
      dynamic context}) async {
    emit(RegisterLoadingSatate());
    bool bass = true;
    try {
      final credential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailAddress,
        password: password,
      );
      credential.user?.updateDisplayName(name);
      credential.user!.sendEmailVerification();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        showToast(
            message: 'The password provided is too weak.',
            state: ToastState.ERROR);
        emit(RegisterErrorSatate(e.code));
        bass = false;
      } else if (e.code == 'email-already-in-use') {
        showToast(
            message: 'The account already exists for that email.',
            state: ToastState.ERROR);
        bass = false;
        emit(RegisterErrorSatate(e.code));
      }
    } catch (e) {
      print(e);
    }
    if (bass) {
      showToast(
          message: 'You registed successfully', state: ToastState.SUCCESS);
      showToast(
          message: 'Please verify your email before signing in',
          state: ToastState.WARNING);
      FirebaseFirestore.instance
          .collection('favourites')
          .doc('${FirebaseAuth.instance.currentUser!.email}')
          .set({});
      FirebaseFirestore.instance
          .collection('favourites')
          .doc('${FirebaseAuth.instance.currentUser!.email}')
          .collection('exercises')
          .add({}).then((value) {
        value.delete();
      });

      emit(RegisterSuccessSatate());
      navigateAndFinish(context, LoginScreen());
    }
  }

  IconData suffix = Icons.visibility_outlined;
  bool isPassword = true;

  void changePasswordVisibility() {
    isPassword = !isPassword;
    suffix =
        isPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined;
    emit(ChangePasswordVisibilitySatate());
  }
}
