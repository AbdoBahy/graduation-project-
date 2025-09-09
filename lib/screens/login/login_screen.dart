import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:etmarn/screens/forgetPassword/forgetPassword_screen.dart';
import 'package:etmarn/screens/login/cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/component/components.dart';
import '../register/register_screen.dart';
import 'cubit/cubit.dart';

class LoginScreen extends StatelessWidget {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: BlocConsumer<LoginCubit, LoginStates>(
        listener: (context, state) {},
        builder: (context, state) {
          return  Scaffold(
              body: SingleChildScrollView(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Form(
                      key: formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: double.infinity,
                            height: 200,
                            child: Image(image: AssetImage('images/logo.png'))),
                          
                          Text('LOGIN',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 40)),
                          Text(
                              'Login now to start a new healthy life with no injuries',
                              style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 20,
                                  color: Colors.grey[600])),
                          SizedBox(
                            height: 40,
                          ),
                          TextFormField(
                            controller: emailController,
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'The email address must be added';
                              }
                            },
                            decoration: InputDecoration(
                              labelText: 'Email',
                              prefixIcon: Icon(Icons.mail),
                              border: OutlineInputBorder(),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          TextFormField(
                            controller: passwordController,
                            keyboardType: TextInputType.visiblePassword,
                            obscureText: LoginCubit.get(context).isPassword,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'The password must be added';
                              }
                            },
                            decoration: InputDecoration(
                              labelText: 'Password',
                              prefixIcon: Icon(Icons.lock),
                              suffixIcon: IconButton(
                                icon: Icon(LoginCubit.get(context).suffix),
                                onPressed: () {
                                  LoginCubit.get(context)
                                      .changePasswordVisibility();
                                },
                              ),
                              border: OutlineInputBorder(),
                            ),
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          ConditionalBuilder(
                            condition: state is! LoginLoadingSatate,
                            builder: (BuildContext context) => defaultButton(
                              text: 'login',
                              function: () {
                                if (formKey.currentState!.validate()) {
                                  LoginCubit.get(context).userLogin(
                                      emailAddress: emailController.text,
                                      password: passwordController.text,
                                      context: context);
                                }
                              },
                              isUpperCase: true,
                            ),
                            fallback: (BuildContext context) =>
                                Center(child: CircularProgressIndicator()),
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          ConditionalBuilder(
                            condition: state is! LoginLoadingSatate,
                            builder: (BuildContext context) => Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('Sign in with',
                                style: TextStyle(
                                  fontSize: 20
                                ),),
                                Icon(Icons.arrow_forward_rounded),
                                MaterialButton(
                                  child: Container(
                                    width: 100,
                                    height: 100,
                                    child: Image(image: NetworkImage('https://cdn-icons-png.flaticon.com/512/2991/2991148.png'))),
                                  onPressed: () async{
                                    await LoginCubit.get(context).signInWithGoogle(context);
                                  },
                                ),
                              ],
                            ),
                            fallback: (BuildContext context) =>
                                Center(child: CircularProgressIndicator()),
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Don\'t have an account?'),
                              TextButton(
                                  onPressed: () {
                                    navigateTo(context, RegisterScreen());
                                  },
                                  child: Text('REGISTER')),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              TextButton(
                                  onPressed: () {
                                    navigateTo(context, ForgetPasswordScreen());
                                  },
                                  child: Text('Forgot your password')),
                            ],
                          )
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
