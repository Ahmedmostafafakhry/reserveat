import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/components/components.dart';
import 'package:grad2/layout/Admin_layout/cubit/admin_cubit.dart';
import 'package:grad2/layout/Admin_layout/cubit/admin_state.dart';
import 'package:grad2/models/reservation_app/comments_model.dart';

import '../requests/requests.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AdminCubit()..getAdminData()..getComments(),
      child: BlocConsumer<AdminCubit, AdminStates>(
        builder: (context, state) {
          var model = AdminCubit.get(context).adminUserModel;
          var comments = AdminCubit.get(context).commentUser;
          return SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    left: 20.0,
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "${model?.name?.toUpperCase()}",
                      textAlign: TextAlign.start,
                      style: TextStyle(
                          fontSize: 20.0, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                SizedBox(
                  height: 20.0,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        navigateTo(context, RequestsScreen());
                      },
                      child: Container(
                        width: 200,
                        height: 300,
                        decoration: BoxDecoration(
                          color: Color.fromARGB(255, 10, 196, 227),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: TextButton.icon(
                            onPressed: () {},
                            icon: Icon(
                              Icons.mobile_friendly,
                              size: 50.0,
                            ),
                            label: Text(
                              "Requests",
                              style: TextStyle(fontSize: 13.0),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 10.0,
                    ),
                    Column(
                      children: [
                        Container(
                          width: 150,
                          height: 145,
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 235, 186, 253),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: TextButton.icon(
                              onPressed: () {},
                              icon: Icon(
                                Icons.table_bar,
                                size: 30.0,
                              ),
                              label: Text(
                                "Tables",
                                style: TextStyle(fontSize: 15),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10.0,
                        ),
                        Container(
                          width: 150,
                          height: 145,
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 214, 129, 252),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: TextButton.icon(
                              onPressed: () {},
                              icon: Icon(
                                Icons.bar_chart,
                                size: 30.0,
                              ),
                              label: Text(
                                "Statistics",
                                style: TextStyle(fontSize: 12.0),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: 20.0,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Customer Feedback",
                      textAlign: TextAlign.start,
                      style: TextStyle(
                          fontSize: 20.0, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                SizedBox(
                  height: 20.0,
                ),
                Container(
                  height: 200,
                  child: ListView.separated(
                    itemBuilder: (context, index) => comment(comments[index]),
                    itemCount: comments.length,
                    separatorBuilder: (context, index) => SizedBox(
                      height: 15.0,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
        listener: (context, state) {},
      ),
    );
  }
}

Widget comment(CommentsUserModel commentsUserModel) => Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Container(
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 255, 250, 250),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 5,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 22.0,
                    backgroundImage: NetworkImage(
                        "${commentsUserModel.image}"), // Provide a valid image URL or use AssetImage
                  ),
                  SizedBox(width: 8.0),
                  Text("${commentsUserModel.customerName}"),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 50.0),
                child: Text(
                  "${commentsUserModel.comments}",
                  style: TextStyle(fontSize: 12.0),
                ),
              ),
            ],
          ),
        ),
      ),
    );
