import 'package:bloc/bloc.dart';
import 'package:etmarn/screens/home/home.dart';
import 'package:etmarn/screens/login/cubit/states.dart';
import 'package:etmarn/shared/component/components.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LoginCubit extends Cubit<LoginStates> {
  LoginCubit() : super(LoginInitialSatate());

  static LoginCubit get(context) => BlocProvider.of(context);

  void userLogin(
      {required String emailAddress,
      required String password,
      dynamic context}) async {
    emit(LoginLoadingSatate());
    bool bass = true;
    bool wrong = true;

    try {
      final credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: emailAddress, password: password);
      if (!credential.user!.emailVerified) {
        bass = false;
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        showToast(
            message: 'No user found for that email.', state: ToastState.ERROR);
        emit(LoginErrorSatate(e.code));
        bass = false;
        wrong = false;
      } else if (e.code == 'wrong-password') {
        showToast(
            message: 'Wrong password provided for that user.',
            state: ToastState.ERROR);
        emit(LoginErrorSatate(e.code));
        bass = false;
        wrong = false;
      }
    }
    if (bass) {
      showToast(message: 'Loging in successfully', state: ToastState.SUCCESS);
      emit(LoginSuccessSatate());
      navigateAndFinish(context, Home());
    } else if (wrong) {
      showToast(message: 'Please verify your email', state: ToastState.ERROR);
      emit(LoginErrorSatate('The email do not verified'));
    }
  }

  Future<UserCredential> signInWithGoogle(context) async {
    final GoogleSignInAccount? googleUser = await GoogleSignIn(scopes: ['profile', 'email']).signIn();

    final GoogleSignInAuthentication? googleAuth =
        await googleUser?.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth?.accessToken,
      idToken: googleAuth?.idToken,
    );

    showToast(message: 'Loging in successfully', state: ToastState.SUCCESS);
    emit(LoginSuccessSatate());
    navigateAndFinish(context, Home());
    return await FirebaseAuth.instance.signInWithCredential(credential);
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
