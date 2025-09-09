import 'package:etmarn/shared/component/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';

class CategoriesExercises extends StatelessWidget {
  List<dynamic> exercises = [];
  String part = '';
  CategoriesExercises(List<dynamic> list,String part) {
    exercises = list;
    this.part = part;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('$part'),
      ),
      body: pageBuilder(exercises, context));
  }
}
