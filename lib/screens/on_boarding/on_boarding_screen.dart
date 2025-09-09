import 'package:etmarn/screens/login/login_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:etmarn/shared/network/local/cache_helper.dart';
import 'package:etmarn/shared/component/components.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../modules/onbording/onboarding_module.dart';
import '../../styles/colors.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  List<BoardingModel> boarding = [
    BoardingModel(
        'https://us.123rf.com/450wm/romastudio/romastudio1710/romastudio171000034/87754856-back-view-torso-of-muscular-man-on-dark-background-strength-and-motivation.jpg?ver=6',
        'Need to gain muscle?',
        'With Etmarn you will get the muscles you desire.'),
    BoardingModel(
        'https://img.freepik.com/premium-photo/bodybuilder-handsome-strong-athletic-rough-man-pumping-up-muscles-biceps-workout-fitness-bodybuilding-concept_174475-2405.jpg?w=2000',
        'Want to maintain your health?',
        'Etmarn will help you to have a better healthy life.'),
    BoardingModel(
        'https://thumbs.dreamstime.com/b/bodybuilder-shoulder-pain-muscular-shirtless-man-over-gray-background-concept-highlighted-glowing-red-spot-61055797.jpg',
        'Want to avoid injuries?',
        'Etmarn enables you to do all the exercises on your own without the help of anyone using artificial intelligence'),
  ];

  var boardController = PageController();
  bool isLast = false;

  void submit() {
    CacheHelper.saveData(key: "onBoarding", value: true).then(
        (value) => {if (value!) navigateAndFinish(context, LoginScreen())});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Etmarn'),
        actions: [TextButton(onPressed: submit, child: Text('SKIP'))],
      ),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                onPageChanged: (int index) {
                  if (index == boarding.length - 1) {
                    isLast = true;
                  } else {
                    isLast = false;
                  }
                },
                controller: boardController,
                physics: BouncingScrollPhysics(),
                itemBuilder: (context, index) =>
                    bulidBoardinItem(boarding[index]),
                itemCount: boarding.length,
              ),
            ),
            SizedBox(
              height: 40,
            ),
            Row(
              children: [
                SmoothPageIndicator(
                    controller: boardController,
                    count: boarding.length,
                    effect: ExpandingDotsEffect(
                      dotColor: Colors.grey,
                      activeDotColor: defaultColor,
                      dotHeight: 5,
                      dotWidth: 20,
                    )),
                Spacer(),
                FloatingActionButton(
                  onPressed: () {
                    if (isLast) submit();
                    else {
                      boardController.nextPage(
                          duration: Duration(milliseconds: 700),
                          curve: Curves.decelerate);
                    }
                  },
                  child: Icon(Icons.arrow_forward_ios),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
