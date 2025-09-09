import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:etmarn/screens/categories%20exercises/CategoriesExercises.dart';
import 'package:etmarn/styles/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../screens/exercise/Exercise.dart';

Widget myDivider() => Container(
      width: double.infinity,
      height: 1.0,
      color: defaultColor,
    );

void navigateTo(context, widget) => Navigator.push(
    context, MaterialPageRoute(builder: (BuildContext context) => widget));

void navigateAndFinish(context, widget) => Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (BuildContext context) => widget),
      (route) => false,
    );

void showToast({required String message, required ToastState state}) =>
    Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 5,
        backgroundColor: chooseToastColor(state),
        textColor: Colors.white,
        fontSize: 16.0);

enum ToastState { SUCCESS, ERROR, WARNING }

Color? chooseToastColor(ToastState state) {
  Color color;
  switch (state) {
    case ToastState.SUCCESS:
      color = Colors.green;
      break;

    case ToastState.ERROR:
      color = Colors.red;
      break;

    case ToastState.WARNING:
      color = Colors.amber;
      break;
  }
  return color;
}

Widget defaultButton(
        {required String text,
        required Function function,
        double radius = 0,
        double width = double.infinity,
        Color background = defaultColor,
        bool isUpperCase = true}) =>
    Container(
      width: width,
      decoration: BoxDecoration(
          color: background, borderRadius: BorderRadius.circular(radius)),
      child: MaterialButton(
        onPressed: () {
          function();
        },
        height: 50,
        child: Text(
          isUpperCase ? text.toUpperCase() : text,
          style: TextStyle(color: Colors.white),
        ),
      ),
    );

Widget buildItem(exercise, context) => Container(
      color: Colors.grey[200],
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Container(
          color: Colors.white,
          width: 100,
          height: 100,
          child: Row(
            children: [
              Image.network('${exercise['gifUrl']}'),
              SizedBox(
                width: 10,
              ),
              Expanded(
                child: Container(
                  height: 100,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          '${exercise['name']}',
                          style: TextStyle(fontSize: 20, color: Colors.black),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        'Body Part : ${exercise['bodyPart']}',
                        style: TextStyle(fontSize: 12, color: defaultColor),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'Equipment : ${exercise['equipment']}',
                        style: TextStyle(fontSize: 12, color: defaultColor),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'Target : ${exercise['target']}',
                        style: TextStyle(fontSize: 12, color: defaultColor),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
              MaterialButton(
                onPressed: (() => navigateTo(context, Exercise(exercise))),
                child: Icon(Icons.arrow_forward_ios_sharp),
                minWidth: 20,
                height: 20,
              )
            ],
          ),
        ),
      ),
    );

Widget pageBuilder(list, context) => ConditionalBuilder(
    condition: list.length > 0,
    builder: (context) => ListView.separated(
          itemBuilder: (context, index) => buildItem(list[index], context),
          itemCount: list.length,
          separatorBuilder: (context, index) => myDivider(),
        ),
    fallback: (context) => Center(child: CircularProgressIndicator()));

Widget categoriesItem(String bodyPart, context, List<dynamic> list) =>
    MaterialButton(
      onPressed: () => navigateTo(context, CategoriesExercises(list, bodyPart)),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Container(
          color: Colors.white,
          width: double.infinity,
          height: 80,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(bodyPart,
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold))
            ],
          ),
        ),
      ),
    );

Widget categoriesBuilder(List list, List<List<dynamic>> all) =>
    ConditionalBuilder(
      condition: list.length > 0 && all.length > 0,
      builder: (context) => ListView.separated(
          itemBuilder: (context, index) =>
              categoriesItem(list[index], context, all[index]),
          separatorBuilder: (context, index) => myDivider(),
          itemCount: list.length),
      fallback: (BuildContext context) =>
          Center(child: CircularProgressIndicator()),
    );
