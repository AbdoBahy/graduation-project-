import 'package:etmarn/screens/body_parts/cubit/cubit.dart';
import 'package:etmarn/screens/body_parts/cubit/states.dart';
import 'package:etmarn/shared/component/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BodyParts extends StatelessWidget {
  const BodyParts({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => BodyPartsCubit()..readJsonFile(),
        child: BlocConsumer<BodyPartsCubit,BodyPartsStates>(
          listener: (context, state) {},
          builder: (context, state) {
            var cubit = BodyPartsCubit.get(context);
            return categoriesBuilder(cubit.bodyParts, cubit.allLists);
          },
        ));
  }
}
