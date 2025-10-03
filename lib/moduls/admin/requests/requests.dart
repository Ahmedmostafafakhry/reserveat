

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/layout/Admin_layout/cubit/admin_cubit.dart';
import 'package:grad2/layout/Admin_layout/cubit/admin_state.dart';

import '../../../models/reservation_app/Reservation_model.dart';
import '../../../shared/styles/colors.dart';
import '../../../shared/styles/icon_broken.dart';

class RequestsScreen extends StatelessWidget {
  const RequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AdminCubit()..getReservations(),
      child: BlocConsumer<AdminCubit, AdminStates>(
        builder: (context, state) {
          var user = AdminCubit.get(context).users;
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              iconTheme: IconThemeData(color: Colors.black),
              systemOverlayStyle: SystemUiOverlayStyle.dark,
              backgroundColor: Colors.white,
              title: Text(
                "Requests page",
                style: TextStyle(color: ColorConstant.blackColor),
              ),
            ),
            body: SingleChildScrollView(
                child: Column(
              children: [
                ListView.separated(
                    separatorBuilder: (context, index) =>
                        SizedBox(height: 10.0),
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) =>
                        buildpostItem(context, user[index]),
                    itemCount: user.length),
              ],
            )),
          );
        },
        listener: (context, state) {},
      ),
    );
  }
}

Widget buildpostItem(context, ResrvationModel reservationModel) => Card(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      elevation: 5.0,
      margin: EdgeInsets.symmetric(horizontal: 8.0),
      child: Padding(
        padding: EdgeInsets.all(10.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(
            children: [
              // CircleAvatar(
              //   radius: 20.0,
              //   backgroundImage: NetworkImage(
              //       "https://img.freepik.com/free-photo/beautiful-portrait-teenager-woman_23-2149453395.jpg?t=st=1716757370~exp=1716760970~hmac=83a872e9563358354e6ea81ca0c20312f61a347912bcf6e8f7717f8181ba0f82&w=900"),
              // ),
              SizedBox(
                width: 15.0,
              ),
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        "${reservationModel.customername}",
                        style: TextStyle(
                            height: 1.4,
                            fontSize: 15.0,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              )),
              SizedBox(
                width: 15.0,
              ),
              TextButton(
                  onPressed: () {
                    tables(context, ColorConstant.grayColor, reservationModel);
                  },
                  child: Text(
                    "Show Tables",
                    style: TextStyle(fontSize: 10),
                  )),
              TextButton(
                  onPressed: () {
                   AdminCubit.get(context).deleteReservation(reservationModel.reservationUid!);
                  },
                  child: Text(
                    "Delete",
                    style: TextStyle(fontSize: 10),
                  ))
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15.0),
            child: Container(
              width: double.infinity,
              height: 1.0,
              color: Colors.grey[400],
            ),
          ),
          Row(
            children: [
              Text("Date:".toUpperCase(),
                  style:
                      TextStyle(fontSize: 15, color: ColorConstant.grayColor)),
              SizedBox(
                width: 17.0,
              ),
              Expanded(
                child: Text("${reservationModel.time}".toUpperCase(),
                    style:
                        TextStyle(fontSize: 12, color: ColorConstant.blackColor)),
              ),
              SizedBox(
                width: 17.0,
              ),
            ],
          ),
          Row(
            children: [
              Text("Deposite:".toUpperCase(),
                  style:
                      TextStyle(fontSize: 15, color: ColorConstant.grayColor)),
              SizedBox(
                width: 17.0,
              ),
              Text("100EGP".toUpperCase(),
                  style:
                      TextStyle(fontSize: 15, color: ColorConstant.blackColor)),
              SizedBox(
                width: 17.0,
              ),
            ],
          ),
          Row(
            children: [
              Text("Decoration:".toUpperCase(),
                  style:
                      TextStyle(fontSize: 15, color: ColorConstant.grayColor)),
              SizedBox(
                width: 17.0,
              ),
              Expanded(
                child: Text("${reservationModel.addsomthing}".toUpperCase(),
                    style: TextStyle(
                        fontSize: 15, color: ColorConstant.blackColor)),
              ),
              SizedBox(
                width: 17.0,
              ),
            ],
          ),
          Row(
            children: [
              Text("Size:".toUpperCase(),
                  style:
                      TextStyle(fontSize: 15, color: ColorConstant.grayColor)),
              SizedBox(
                width: 17.0,
              ),
              Text("${reservationModel.size}".toUpperCase(),
                  style:
                      TextStyle(fontSize: 15, color: ColorConstant.blackColor)),
              SizedBox(
                width: 17.0,
              ),
            ],
          ),
          Row(
            children: [
              Text("Occasion:".toUpperCase(),
                  style:
                      TextStyle(fontSize: 15, color: ColorConstant.grayColor)),
              SizedBox(
                width: 17.0,
              ),
              Expanded(
                child: Text("${reservationModel.occasion}".toUpperCase(),
                    style:
                        TextStyle(fontSize: 11.0, color: ColorConstant.blackColor)),
              ),
              SizedBox(
                width: 17.0,
              ),
            ],
          ),
        ]),
      ),
    );

Future tables(context, Color color, ResrvationModel reservationModel) =>
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5), // Set border radius to zero
          ),
          content: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    "table1:",
                    style: TextStyle(color: color),
                  ),
                  Text("${reservationModel.table1}")
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    "Table2:",
                    style: TextStyle(color: color),
                  ),
                  Text("${reservationModel.table2}")
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    "Table3:",
                    style: TextStyle(color: color),
                  ),
                  Text("${reservationModel.table3}")
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    "Table4:",
                    style: TextStyle(color: color),
                  ),
                  Text("${reservationModel.table4}")
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    "Table5:",
                    style: TextStyle(color: color),
                  ),
                  Text("${reservationModel.table5}")
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    "Table6:",
                    style: TextStyle(color: color),
                  ),
                  Text("${reservationModel.table6}")
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    "Table7:",
                    style: TextStyle(color: color),
                  ),
                  Text("${reservationModel.table7}")
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    "Table8:",
                    style: TextStyle(color: color),
                  ),
                  Text("${reservationModel.table8}")
                ],
              ),
            ],
          ),
          title: Text("All Tables"),
          actions: [
            TextButton(
                onPressed: () => Navigator.of(context).pop(), child: Text("ok"))
          ],
        );
      },
    );
