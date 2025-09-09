// ignore_for_file: deprecated_member_use

import 'package:etmarn/screens/exercise/cubit/states.dart';
import 'package:etmarn/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';
import 'cubit/cubit.dart';

class Exercise extends StatelessWidget {
  dynamic exercise;
  Exercise(dynamic exercise) {
    this.exercise = exercise;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => ExerciseCubit(),
      child: BlocConsumer<ExerciseCubit, ExerciseStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = ExerciseCubit.get(context);
          return Scaffold(
            appBar: AppBar(
              title: Text(
                '${exercise['name']}',
                style: const TextStyle(fontSize: 25, color: Colors.black),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
                color: Colors.grey[200],
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Container(
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.network('${exercise['gifUrl']}'),
                        Text(
                          'Full name : ${exercise['name']}',
                          style: const TextStyle(
                              fontSize: 25, color: Colors.black),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          'Body Part : ${exercise['bodyPart']}',
                          style: const TextStyle(
                              fontSize: 25, color: Colors.black),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          'Equipment : ${exercise['equipment']}',
                          style: const TextStyle(
                              fontSize: 25, color: Colors.black),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          'Target : ${exercise['target']}',
                          style: const TextStyle(
                              fontSize: 25, color: Colors.black),
                        ),
                        const SizedBox(
                          height: 40,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            FloatingActionButton(
                              onPressed: () {
                                cubit.chnageFav(exercise);
                              },
                              backgroundColor: cubit.floatingColor,
                              child: Icon(cubit.favicon),
                            ),
                          ],
                        ),
                        Expanded(
                          child: MaterialButton(
                            onPressed: () async {
                              if (await Permission.camera.isGranted) {
                                const WebViewConfiguration(
                                  enableDomStorage: true,
                                  enableJavaScript: true,
                                );
                                var uri = Uri.tryParse(
                                    'https://teachablemachine.withgoogle.com/models/ZvFnic5Fi/');
                                launch(uri.toString());
                              } else {
                                await Permission.camera.request();
                              }
                            },
                            child: Container(
                              height: 40,
                              width: double.infinity - 20,
                              color: defaultColor,
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text('Start Workout',
                                      style: TextStyle(
                                          fontSize: 30, color: Colors.white)),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
