



import 'package:etmarn/screens/search/cubit/cubit.dart';
import 'package:etmarn/screens/search/cubit/states.dart';
import 'package:etmarn/shared/component/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchScreen extends StatelessWidget {
  var searchController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchCubit()..readJsonFile(),
      child: BlocConsumer<SearchCubit, SearchStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = SearchCubit.get(context);
          return Scaffold(
            appBar: AppBar(
              title: Text('Search'),
            ),
            body:
                Form(
                    key: formKey,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 10,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: TextFormField(
                            controller: searchController,
                            keyboardType: TextInputType.text,
                            decoration: InputDecoration(
                              labelText: 'search',
                              suffix: Icon(Icons.search),
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: defaultButton(
                              text: 'Search',
                              function: () {
                                cubit.search(searchController.text);
                              },
                              width: double.infinity),
                        ),

                SizedBox(
                  height: 0,
                ),
                if (state is SearchLoadingSatate) LinearProgressIndicator(),
                SizedBox(
                  height: 20,
                ),
                if (state is SearchSuccessSatate)
                  Expanded(child: pageBuilder(cubit.result, context))
              

              ],
            ))
          );
        },
      ),
    );
  }
}
