import 'package:flutter/material.dart';
import 'package:grad2/moduls/admin/Admin_reserve_login/reserve.dart';
import 'package:grad2/moduls/customer/Customer_reserve_login/reserve.dart';

import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../components/components.dart';
import '../../../shared/network/local/cach_helper.dart';
import '../../../shared/styles/colors.dart';

class BordingModel {
  final String? image;
  final String? text;
  final String? body;

  BordingModel({required this.image, required this.text, required this.body});
}

class OnBoardingScreenApp extends StatefulWidget {
  @override
  State<OnBoardingScreenApp> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreenApp> {
  List<BordingModel> boarding = [
    BordingModel(
        image: "assets/images/first-photo.png",
        text: 'CREATE AND MANAGE RESERVATION ',
        body:
            ' Easily create and manage your restaurant reservations. Plan your dining experiences with ease and stay updated on your bookings.'),
    BordingModel(
        image: "assets/images/second-photo.png",
        text: 'PAYMENT OPTION',
        body:
            'Choose from a variety of secure payment methods to complete your reservation. Enjoy flexible and convenient payment options.'),
    BordingModel(
        image: "assets/images/Cafe_background-removebg-preview.png",
        text: 'READY TO RESERVE',
        body:
            'Discover top dining spots and reserve your table in just a few clicks. Your next great meal is just moments away.'),
    BordingModel(
        image: "assets/images/Man asking a chatbot questions.png",
        text: 'READY TO RESERVE',
        body:
            'Quickly secure your table at the best restaurants. Explore, reserve, and enjoy exceptional dining experiences without the wait.'),
  ];

  var onBoardingController = PageController();
  bool isLast = false;

  void submitCustomer() {
    CachHelper.saveData(
      key: 'onBoardingcutsomer',
      value: true,
    ).then((value) {
      if (value) {
        navigateAndFinish(context, ReserveLoginScreen());
      }
    });
  }

  void submitOwner() {
    CachHelper.saveData(
      key: 'onBoardingowner',
      value: true,
    ).then((value) {
      if (value) {
        navigateAndFinish(context, AdminLoginScreen());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          actions: [
            // TextButton(
            //     onPressed: () {

            //     },
            //     child: Text(
            //       "Skip",
            //       style: TextStyle(
            //           color: defaultColor,
            //           fontWeight: FontWeight.bold,
            //           fontSize: 15.0),
            //     ))
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: PageView.builder(
                  controller: onBoardingController,
                  physics: BouncingScrollPhysics(),
                  onPageChanged: (index) {
                    if (index == boarding.length - 1) {
                      setState(() {
                        isLast = true;
                        print("last");
                      });
                    } else {
                      setState(() {
                        isLast = false;
                        print("not last");
                      });
                    }
                  },
                  itemBuilder: (context, index) =>
                      buildBoardingItem(boarding[index]),
                  itemCount: boarding.length,
                ),
              ),
              SizedBox(
                height: 40.0,
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 30),
                    child: SmoothPageIndicator(
                        controller: onBoardingController,
                        effect: ExpandingDotsEffect(
                            dotColor: Colors.grey,
                            activeDotColor: defaultColor,
                            dotHeight: 10,
                            expansionFactor: 4,
                            dotWidth: 10,
                            spacing: 5),
                        count: boarding.length),
                  )
                ],
              ),

              // Spacer(),
              if (isLast) floatingactionbutton2() else floatingactionbutton()
            ],
          ),
        ));
  }

  Widget floatingactionbutton() => FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        onPressed: () {
          if (isLast) {
            submitCustomer();
          } else {
            onBoardingController.nextPage(
                duration: Duration(milliseconds: 750),
                curve: Curves.fastLinearToSlowEaseIn);
          }
        },
        child: Icon(
          Icons.arrow_forward_ios,
        ),
      );

  Widget floatingactionbutton2() => Container(
        width: double.infinity,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              child: FloatingActionButton(
                  backgroundColor: Color.fromARGB(255, 134, 11, 9),
                  heroTag: "customer",
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50)),
                  onPressed: () {
                    if (isLast) {
                      submitCustomer();
                    } else {
                      onBoardingController.nextPage(
                          duration: Duration(milliseconds: 750),
                          curve: Curves.fastLinearToSlowEaseIn);
                    }
                  },
                  child: Text(
                    "Customer",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.white),
                  )),
            ),
            SizedBox(
              height: 15.0,
            ),
            Container(
              width: double.infinity,
              child: FloatingActionButton(
                  backgroundColor: Color.fromARGB(255, 124, 133, 9),
                  heroTag: "owner",
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50)),
                  onPressed: () {
                    if (isLast) {
                      submitOwner();
                    } else {
                      onBoardingController.nextPage(
                          duration: Duration(milliseconds: 750),
                          curve: Curves.fastLinearToSlowEaseIn);
                    }
                  },
                  child: Text(
                    "owner",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.white),
                  )),
            ),
            SizedBox(
              height: 10.0,
            ),
          ],
        ),
      );

  Widget buildBoardingItem(BordingModel model) => Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "${model.text}",
            style: TextStyle(
                fontSize: 15.0,
                fontWeight: FontWeight.bold,
                color: Colors.white),
            textAlign: TextAlign.center,
          ),
          SizedBox(
            height: 30.0,
          ),
          Expanded(child: Image(image: AssetImage("${model.image}"))),
          SizedBox(
            height: 30.0,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 25.0),
            child: Text(
              textAlign: TextAlign.center,
              "${model.body}",
              style: TextStyle(
                  fontSize: 10.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
          ),
        ],
      );
}
