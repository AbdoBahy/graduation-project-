import 'package:etmarn/screens/favourites/cubit/cubit.dart';
import 'package:etmarn/screens/favourites/cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/component/components.dart';

class Favourites extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => favCubit()..getFav(),
      child: BlocConsumer<favCubit, favStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = favCubit.get(context);
          return Scaffold(
              body: RefreshIndicator(
                  onRefresh: () async {
                    cubit.getFav();
                  },
                  child: pageBuilder(cubit.favList, context)));
        },
      ),
    );
  }
}
