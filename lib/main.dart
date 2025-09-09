import 'package:bloc/bloc.dart';
import 'package:etmarn/screens/home/home.dart';
import 'package:etmarn/screens/on_boarding/on_boarding_screen.dart';
import 'package:etmarn/shared/bloc_observer.dart';
import 'package:etmarn/shared/network/local/cache_helper.dart';
import 'package:etmarn/styles/themes.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:permission_handler/permission_handler.dart';
import 'screens/login/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
  await CacheHelper.init();
  await Firebase.initializeApp();
  await Permission.camera.request();

  var user = FirebaseAuth.instance.currentUser;

  bool? isDark = CacheHelper.getData(key: 'isDark');
  Widget widget;
  bool? onBoarding = CacheHelper.getData(key: 'onBoarding') == null
      ? false
      : CacheHelper.getData(key: 'onBoarding');

  if (onBoarding!) {
    if (user == null) {
      widget = LoginScreen();
    } else {
      widget = Home();
    }
  } else
    widget = OnBoardingScreen();

  runApp(MyApp(isDark, widget));
}

class MyApp extends StatelessWidget {
  final bool? isDark;
  final Widget? startWidget;

  MyApp(
    bool? this.isDark,
    Widget? this.startWidget,
  );

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Etmarn',
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      home: startWidget,
    );
  }
}
