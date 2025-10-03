import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/layout/Customer_layout/cubit/reserveat_cubit.dart';
import 'package:grad2/layout/Customer_layout/cubit/reserveat_state.dart';

import '../../../components/components.dart';
import '../../../models/reservation_app/admin_user_model.dart';
import 'make_reservation_screen2.dart';

class MakeReservationScreen extends StatelessWidget {
  final AdminUserModel adminUserModel;


  MakeReservationScreen({super.key, required this.adminUserModel});

  TextEditingController DateController = TextEditingController();
  TextEditingController specialRequestController = TextEditingController();
  String? size;
  String? occasion;
  String? reserveUid;


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReserveCubit()
        ..getuserData()
        ..getAdminData(),
      child: BlocConsumer<ReserveCubit, ReserveStates>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: Text(
                      "party size",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  SizedBox(
                    height: 20.0,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 150,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Color.fromARGB(255, 131, 17, 9),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            dropdownColor: Color.fromARGB(255, 131, 17, 9),
                            iconEnabledColor: Colors.white,
                            style: TextStyle(color: Colors.white, fontSize: 16),
                            items: ReserveCubit.get(context)
                                .item
                                .map((String item) {
                              return DropdownMenuItem<String>(
                                value: item,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 5.0),
                                  child: Text(item),
                                ),
                              );
                            }).toList(),
                            onChanged: (value) {
                              ReserveCubit.get(context).dropdownMenue(value);
                              size = value;
                              print(size);
                            },
                            value: ReserveCubit.get(context).dropdownValue,
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 20.0,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16.0, vertical: 8.0),
                          child: TextFormField(
                            controller: DateController,
                            decoration: InputDecoration(
                              labelText: "Reserve date",
                              labelStyle: TextStyle(
                                color: Colors.white,
                                fontSize: 18.0,
                                fontWeight: FontWeight.bold,
                              ),
                              fillColor: Colors.white.withOpacity(0.1),
                              filled: true,
                              prefixIcon: Icon(
                                Icons.calendar_month,
                                color: Colors.white,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                                // borderSide: BorderSide(color: Colors.black, width: 2.0),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                                borderSide:
                                    BorderSide(color: Colors.white, width: 2.0),
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                  vertical: 15.0, horizontal: 20.0),
                            ),
                            style: TextStyle(color: Colors.white),
                            readOnly: true,
                            onTap: () async {
                              ReserveCubit.get(context).showDateGraduation(
                                  context, DateController.text);
                              print(DateController.text);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20.0,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: Text(
                      "Special Request",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Container(
                      width: double.infinity, // Full width
                      height: 80, // Fixed height
                      child: TextFormField(
                        controller: specialRequestController,
                        maxLines: 10,
                        decoration: InputDecoration(
                          labelText: "Enter text",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20.0,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: Text(
                      "Special Request",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  SizedBox(
                    height: 20.0,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0),
                          child: Container(
                            height: 80,
                            decoration: BoxDecoration(
                              color: Color.fromARGB(255, 131, 17, 9),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding:
                                const EdgeInsets.symmetric(horizontal: 8.0),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                dropdownColor: Color.fromARGB(255, 131, 17, 9),
                                iconEnabledColor: Colors.white,
                                style: TextStyle(
                                    color: Colors.white, fontSize: 16),
                                items: ReserveCubit.get(context)
                                    .itemspecial
                                    .map((String item) {
                                  return DropdownMenuItem<String>(
                                    value: item,
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 5.0),
                                      child: Text(item),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  ReserveCubit.get(context)
                                      .dropdownMenue2(value);
                                  print(value);
                                  occasion = value;
                                },
                                value: ReserveCubit.get(context)
                                    .dropdownValuespecial,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20.0,
                  ),
                  Center(
                    child: Container(
                      width: 200,
                      height: 80,
                      child: ElevatedButton(
                          style: ButtonStyle(
                              shape: MaterialStateProperty.all<
                                      RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10))),
                              backgroundColor: MaterialStatePropertyAll(
                                  const Color.fromARGB(255, 131, 17, 9))),
                          onPressed: () {
                            ReserveCubit.get(context).makeReservation(
                                size: size,
                                time: DateController.text,
                                addsomthing: specialRequestController.text,
                                occasion: occasion,
                                adminId: adminUserModel.uId,
                                resturantname: adminUserModel.name,
                                resturantImage: adminUserModel.cover);
                          },
                          child: Text(
                            "Choose your table",
                            style: TextStyle(
                                fontSize: 10,
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          )),
                    ),
                  )
                ],
              ),
            ),
          );
        },
        listener: (context, state) {
          if (state is SuccessGraduationDateState) {
            var date = state.date;
            DateController.text = date;
          }
          reserveUid = ReserveCubit.get(context).reserveUid;

          if (state is MakeReservationSuccessState) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => MakeReservationScreen2(
                    DateController.text,
                    reserveUid,
                    adminUserModel.uId,
                    adminUserModel),
              ),
              (Route<dynamic> route) => false,
            );
          }
        },
      ),
    );
  }
}
