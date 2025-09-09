import 'package:etmarn/screens/all_exercises/cubit/cubit.dart';
import 'package:etmarn/screens/all_exercises/cubit/states.dart';
import 'package:etmarn/shared/component/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllExercises extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AllCubit()..readJsonFile(),
      child: BlocConsumer<AllCubit, AllStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = AllCubit.get(context);
          return Scaffold(
            body: pageBuilder(cubit.exercises, context),
          );
        },
      ),
    );
  }
}
