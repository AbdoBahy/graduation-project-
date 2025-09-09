import 'package:etmarn/screens/login/login_screen.dart';
import 'package:etmarn/shared/component/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Settings extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var formKey = GlobalKey<FormState>();
    var nameControler = TextEditingController();
    nameControler.text = FirebaseAuth.instance.currentUser!.displayName!;
    var passwordControler = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
      ),
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 20,
              ),
              Text(
                'Change Name',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'Submit the field to change',
                style: TextStyle(fontSize: 20, color: Colors.grey),
              ),
              SizedBox(
                height: 10,
              ),
              TextField(
                controller: nameControler,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: 'name',
                  suffix: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (value) async {
                  await FirebaseAuth.instance.currentUser
                      ?.updateDisplayName(value)
                      .then((value) {
                    showToast(
                        message: 'Your name updated successfully',
                        state: ToastState.SUCCESS);
                  });
                },
              ),
              SizedBox(
                height: 40,
              ),
              defaultButton(
                  text: 'Reset your password',
                  function: () async {
                    await FirebaseAuth.instance.sendPasswordResetEmail(
                        email: FirebaseAuth.instance.currentUser!.email!);
                    showToast(
                        message: 'an email has been sent to your mail',
                        state: ToastState.SUCCESS);
                  },
                  isUpperCase: true,
                  width: double.infinity),
              
              SizedBox(
                height: 20,
              ),
              defaultButton(
                  text: 'log out',
                  function: () async {
                    await FirebaseAuth.instance.signOut();
                    showToast(
                        message: 'Signed out successfully',
                        state: ToastState.SUCCESS);
                    navigateAndFinish(context, LoginScreen());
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
