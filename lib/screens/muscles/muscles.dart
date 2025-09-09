import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/component/components.dart';
import 'cubit/cubit.dart';
import 'cubit/states.dart';

class Muscles extends StatelessWidget {
  const Muscles({super.key});

  @override
  Widget build(BuildContext context) {
    return  BlocProvider(
        create: (context) => MusclesCubit()..readJsonFile(),
        child: BlocConsumer<MusclesCubit,MusclesStates>(
          listener: (context, state) {},
          builder: (context, state) {
            var cubit = MusclesCubit.get(context);
            return categoriesBuilder(cubit.muscles, cubit.allLists);
          },
        ));
  }
}