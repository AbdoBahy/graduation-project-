import 'package:etmarn/screens/login/login_screen.dart';
import 'package:etmarn/shared/component/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ForgetPasswordScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var formKey = GlobalKey<FormState>();
    var emailControler = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: Text('Forget Password'),
      ),
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 10,
              ),
              TextFormField(
                controller: emailControler,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: 'email',
                  suffix: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'The email address must be added';
                  }
                },
              ),
              SizedBox(
                height: 20,
              ),
              defaultButton(
                  text: 'send email',
                  function: () async {
                    if (formKey.currentState!.validate()) {
                      await FirebaseAuth.instance
                          .sendPasswordResetEmail(email: emailControler.text)
                          .then((value) => {
                                showToast(
                                    message:
                                        'an email has been sent to this email',
                                    state: ToastState.SUCCESS)
                              });
                    }
                  },
                  isUpperCase: true,
                  width: double.infinity),
            ],
          ),
        ),
      ),
    );
  }
}
