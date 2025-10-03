import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:grad2/components/constants.dart';
import 'package:grad2/moduls/customer/account_settings/account_settings_screen.dart';
import 'package:grad2/shared/styles/icon_broken.dart';

import '../../../components/components.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(120.0),
          // Set the preferred height here
          child: AppBar(
            backgroundColor: Colors.red[600],
            title: Text(
              "Settings",
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20.0, top: 25.0),
                child: Text(
                  "GENERAL",
                  style: TextStyle(
                    color: Colors.grey[300],
                    fontSize: 15,
                  ),
                ),
              ),
              SizedBox(
                height: 20.0,
              ),
              InkWell(
                onTap: () {
                  navigateTo(context, account_settings_Screen());
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Row(
                    children: [
                      Icon(IconBroken.Profile),
                      SizedBox(
                        width: 15.0,
                      ),
                      Text(
                        "Account",
                        style: TextStyle(color: Colors.white),
                      ),
                      Spacer(),
                      Icon(Icons.arrow_circle_right_rounded),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              myDivider(),
              SizedBox(
                height: 25.0,
              ),
              InkWell(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        backgroundColor: Color.fromARGB(255, 20, 24, 40),
                        title: Text(
                          "Coming Soon",
                          style: TextStyle(color: Colors.white),
                        ),
                        content: null,
                        actions: [
                          TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: Text("ok"))
                        ],
                      );
                    },
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Row(
                    children: [
                      Icon(Icons.subscriptions),
                      SizedBox(
                        width: 15.0,
                      ),
                      Text(
                        "Subscription plan",
                        style: TextStyle(color: Colors.white),
                      ),
                      Spacer(),
                      Icon(Icons.arrow_circle_right_rounded),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              myDivider(),
              SizedBox(
                height: 25.0,
              ),
              InkWell(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        backgroundColor: Color.fromARGB(255, 20, 24, 40),
                        title: Text(
                          "Coming Soon",
                          style: TextStyle(color: Colors.white),
                        ),
                        content: null,
                        actions: [
                          TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: Text("ok"))
                        ],
                      );
                    },
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Row(
                    children: [
                      Icon(Icons.card_giftcard),
                      SizedBox(
                        width: 15.0,
                      ),
                      Text(
                        "Coupons",
                        style: TextStyle(color: Colors.white),
                      ),
                      Spacer(),
                      Icon(Icons.arrow_circle_right_rounded),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              myDivider(),
              SizedBox(
                height: 25.0,
              ),
              InkWell(
                onTap: () => SignoutCustomer(context),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Row(
                    children: [
                      Icon(Icons.logout),
                      SizedBox(
                        width: 15.0,
                      ),
                      Text(
                        "Logout",
                        style: TextStyle(color: Colors.white),
                      ),
                      Spacer(),
                      Icon(Icons.arrow_circle_right_rounded),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              myDivider(),
              SizedBox(
                height: 25.0,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Row(
                  children: [
                    Icon(Icons.delete),
                    SizedBox(
                      width: 15.0,
                    ),
                    Text(
                      "Delete Account",
                      style: TextStyle(color: Colors.white),
                    ),
                    Spacer(),
                    Icon(Icons.arrow_circle_right_rounded),
                  ],
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              myDivider(),
              Padding(
                padding: const EdgeInsets.only(left: 20.0, top: 25.0),
                child: Text(
                  "FEEDBACK",
                  style: TextStyle(
                    color: Colors.grey[300],
                    fontSize: 15,
                  ),
                ),
              ),
              SizedBox(
                height: 20.0,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Row(
                  children: [
                    Icon(Icons.feedback),
                    SizedBox(
                      width: 15.0,
                    ),
                    Text(
                      "Send Feedback",
                      style: TextStyle(color: Colors.white),
                    ),
                    Spacer(),
                    Icon(Icons.arrow_circle_right_rounded),
                  ],
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              myDivider(),
              SizedBox(
                height: 25.0,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Row(
                  children: [
                    Icon(Icons.chat),
                    SizedBox(
                      width: 15.0,
                    ),
                    Text(
                      "Chat Bot",
                      style: TextStyle(color: Colors.white),
                    ),
                    Spacer(),
                    Icon(Icons.arrow_circle_right_rounded),
                  ],
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              myDivider(),
              SizedBox(
                height: 20.0,
              ),
            ],
          ),
        ));
  }
}
