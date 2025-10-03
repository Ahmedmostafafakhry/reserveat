import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/components/components.dart';
import 'package:grad2/layout/Customer_layout/cubit/reserveat_cubit.dart';
import 'package:grad2/layout/Customer_layout/cubit/reserveat_state.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';

import '../../../models/reservation_app/admin_user_model.dart';
import '../invoice/invoice.dart';

class MakeReservationScreen2 extends StatelessWidget {
  final time;
  final reservationUid;
  final adminUid;
  final AdminUserModel adminUserModel;

  MakeReservationScreen2(
      this.time, this.reservationUid, this.adminUid, this.adminUserModel);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReserveCubit()
        ..getuserData()
        ..getAdminData()
        ..getReservation(adminUid, time),
      child: BlocConsumer<ReserveCubit, ReserveStates>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: Text("${adminUserModel.name}"),
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5.0),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          child:
                              table1(context.read<ReserveCubit>().whitColor1!),
                          onTap: () async {
                            await ReserveCubit.get(context).updateTable1(
                                reservationUid,
                                adminUid,
                                time,
                                "table1",
                                "colorTable1",
                                context.read<ReserveCubit>().whitColor1!);
                            // await ReserveCubit.get(context).updateTable1(
                            //     reservationUid, adminUid, time, "table1");
                          },
                        ),
                        SizedBox(
                          width: 10.0,
                        ),
                        InkWell(
                          child:
                              table2(context.read<ReserveCubit>().whitColor2!),
                          onTap: () async {
                            await ReserveCubit.get(context).updateTable1(
                                reservationUid,
                                adminUid,
                                time,
                                "table2",
                                "colorTable2",
                                context.read<ReserveCubit>().whitColor2!);
                            // await ReserveCubit.get(context).updateTable1(
                            //     reservationUid, adminUid, time, "table2");
                          },
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          child:
                              table3(context.read<ReserveCubit>().whitColor3!),
                          onTap: () async {
                            await ReserveCubit.get(context).updateTable1(
                                reservationUid,
                                adminUid,
                                time,
                                "table3",
                                "colorTable3",
                                context.read<ReserveCubit>().whitColor3!);
                            // await ReserveCubit.get(context).updateTable1(
                            //     reservationUid, adminUid, time, "table3");
                          },
                        ),
                        InkWell(
                          child:
                              table4(context.read<ReserveCubit>().whitColor4!),
                          onTap: () async {
                            await ReserveCubit.get(context).updateTable1(
                                reservationUid,
                                adminUid,
                                time,
                                "table4",
                                "colorTable4",
                                context.read<ReserveCubit>().whitColor4!);
                            // await ReserveCubit.get(context).updateTable1(
                            //     reservationUid, adminUid, time, "table4");
                          },
                        ),
                        InkWell(
                          child:
                              table5(context.read<ReserveCubit>().whitColor5!),
                          onTap: () async {
                            await ReserveCubit.get(context).updateTable1(
                                reservationUid,
                                adminUid,
                                time,
                                "table5",
                                "colorTable5",
                                context.read<ReserveCubit>().whitColor5!);
                            // await ReserveCubit.get(context).updateTable1(
                            //     reservationUid, adminUid, time, "table5");
                          },
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          child:
                              table6(context.read<ReserveCubit>().whitColor6!),
                          onTap: () async {
                            await ReserveCubit.get(context).updateTable1(
                                reservationUid,
                                adminUid,
                                time,
                                "table6",
                                "colorTable6",
                                context.read<ReserveCubit>().whitColor6!);
                            // await ReserveCubit.get(context).updateTable1(
                            //     reservationUid, adminUid, time, "table6");
                          },
                        ),
                        InkWell(
                          child:
                              table7(context.read<ReserveCubit>().whitColor7!),
                          onTap: () async {
                            await ReserveCubit.get(context).updateTable1(
                                reservationUid,
                                adminUid,
                                time,
                                "table7",
                                "colorTable7",
                                context.read<ReserveCubit>().whitColor7!);
                            // await ReserveCubit.get(context).updateTable1(
                            //     reservationUid, adminUid, time, "table7");
                          },
                        ),
                        InkWell(
                          child:
                              table8(context.read<ReserveCubit>().whitColor8!),
                          onTap: () async {
                            await ReserveCubit.get(context).updateTable1(
                                reservationUid,
                                adminUid,
                                time,
                                "table8",
                                "colorTable8",
                                context.read<ReserveCubit>().whitColor8!);
                            // await ReserveCubit.get(context).updateTable1(
                            //     reservationUid, adminUid, time, "table8");
                          },
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    ElevatedButton(
                        style: ButtonStyle(
                            shape: MaterialStateProperty.all<
                                    RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10))),
                            backgroundColor: MaterialStatePropertyAll(
                                const Color.fromARGB(255, 131, 17, 9))),
                        onPressed: () {
                          ReserveCubit.get(context)
                              .getInvoiceData(adminUid, reservationUid);

                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    InvoiceScreen(reservationUid, adminUid)),
                            (Route<dynamic> route) => false,
                          );
                        },
                        child: Text(
                          "Reserve",
                          style: TextStyle(
                              fontSize: 20,
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        )),
                    SizedBox(
                      height: 20.0,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        listener: (BuildContext context, ReserveStates state) {
          if (state is UpdateReservationSuccessState) {
            // return showAlert(context);
          }
        },
      ),
    );
  }
}

void showAlert(context) {
  QuickAlert.show(
    context: context,
    type: QuickAlertType.success,
  );
}

Widget table1(Color color) => Column(
      children: [
        Row(
          children: [
            Container(
              width: 80,
              height: 60,
              decoration: BoxDecoration(
                color: color, // Set the desired color here
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            SizedBox(
              width: 10.0,
            ),
            Container(
              width: 80,
              height: 60,
              decoration: BoxDecoration(
                color: color, // Set the desired color here
                borderRadius: BorderRadius.circular(20),
              ),
            )
          ],
        ),
        SizedBox(
          height: 10.0,
        ),
        Container(
          width: 180,
          height: 70,
          decoration: BoxDecoration(
            color: color, // Set the desired color here
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        SizedBox(
          height: 10.0,
        ),
        Row(
          children: [
            Container(
              width: 80,
              height: 60,
              decoration: BoxDecoration(
                color: color, // Set the desired color here
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            SizedBox(
              width: 10.0,
            ),
            Container(
              width: 80,
              height: 60,
              decoration: BoxDecoration(
                color: color, // Set the desired color here
                borderRadius: BorderRadius.circular(20),
              ),
            )
          ],
        ),
      ],
    );

Widget table2(Color color) => Column(
      children: [
        Row(
          children: [
            Container(
              width: 80,
              height: 60,
              decoration: BoxDecoration(
                color: color, // Set the desired color here
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            SizedBox(
              width: 10.0,
            ),
            Container(
              width: 80,
              height: 60,
              decoration: BoxDecoration(
                color: color, // Set the desired color here
                borderRadius: BorderRadius.circular(20),
              ),
            )
          ],
        ),
        SizedBox(
          height: 10.0,
        ),
        Container(
          width: 180,
          height: 70,
          decoration: BoxDecoration(
            color: color, // Set the desired color here
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        SizedBox(
          height: 10.0,
        ),
        Row(
          children: [
            Container(
              width: 80,
              height: 60,
              decoration: BoxDecoration(
                color: color, // Set the desired color here
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            SizedBox(
              width: 10.0,
            ),
            Container(
              width: 80,
              height: 60,
              decoration: BoxDecoration(
                color: color, // Set the desired color here
                borderRadius: BorderRadius.circular(20),
              ),
            )
          ],
        ),
      ],
    );

Widget table3(Color color) => Column(
      children: [
        Container(
          width: 50,
          height: 40,
          decoration: BoxDecoration(
            color: color, // Set the desired color here
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        SizedBox(
          height: 10.0,
        ),
        Container(
          width: 50,
          height: 110,
          decoration: BoxDecoration(
            color: color, // Set the desired color here
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        SizedBox(
          height: 10.0,
        ),
        Container(
          width: 50,
          height: 40,
          decoration: BoxDecoration(
            color: color, // Set the desired color here
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        SizedBox(
          height: 10.0,
        ),
      ],
    );

Widget table4(Color color) => Column(
      children: [
        Container(
          width: 60,
          height: 50,
          decoration: BoxDecoration(
            color: color, // Set the desired color here
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        SizedBox(
          height: 2.0,
        ),
        Row(
          children: [
            Container(
              width: 60,
              height: 50,
              decoration: BoxDecoration(
                color: color, // Set the desired color here
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            Container(
              width: 140,
              height: 120,
              decoration: BoxDecoration(
                  color: color, // Set the desired color here
                  shape: BoxShape.circle),
            ),
            Container(
              width: 60,
              height: 50,
              decoration: BoxDecoration(
                color: color, // Set the desired color here
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 2.0,
        ),
        Container(
          width: 60,
          height: 50,
          decoration: BoxDecoration(
            color: color, // Set the desired color here
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ],
    );

Widget table5(Color color) => Column(
      children: [
        Container(
          width: 50,
          height: 40,
          decoration: BoxDecoration(
            color: color, // Set the desired color here
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        SizedBox(
          height: 10.0,
        ),
        Container(
          width: 50,
          height: 110,
          decoration: BoxDecoration(
            color: color, // Set the desired color here
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        SizedBox(
          height: 10.0,
        ),
        Container(
          width: 50,
          height: 40,
          decoration: BoxDecoration(
            color: color, // Set the desired color here
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        SizedBox(
          height: 10.0,
        ),
      ],
    );

Widget table6(Color color) => Column(
      children: [
        Container(
          width: 50,
          height: 40,
          decoration: BoxDecoration(
            color: color, // Set the desired color here
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        SizedBox(
          height: 10.0,
        ),
        Container(
          width: 50,
          height: 110,
          decoration: BoxDecoration(
            color: color, // Set the desired color here
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        SizedBox(
          height: 10.0,
        ),
        Container(
          width: 50,
          height: 40,
          decoration: BoxDecoration(
            color: color, // Set the desired color here
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        SizedBox(
          height: 10.0,
        ),
      ],
    );

Widget table7(Color color) => Column(
      children: [
        Container(
          width: 60,
          height: 50,
          decoration: BoxDecoration(
            color: color, // Set the desired color here
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        SizedBox(
          height: 2.0,
        ),
        Row(
          children: [
            Container(
              width: 60,
              height: 50,
              decoration: BoxDecoration(
                color: color, // Set the desired color here
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            Container(
              width: 140,
              height: 120,
              decoration: BoxDecoration(
                  color: color, // Set the desired color here
                  shape: BoxShape.circle),
            ),
            Container(
              width: 60,
              height: 50,
              decoration: BoxDecoration(
                color: color, // Set the desired color here
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 2.0,
        ),
        Container(
          width: 60,
          height: 50,
          decoration: BoxDecoration(
            color: color, // Set the desired color here
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ],
    );

Widget table8(Color color) => Column(
      children: [
        Container(
          width: 50,
          height: 40,
          decoration: BoxDecoration(
            color: color, // Set the desired color here
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        SizedBox(
          height: 10.0,
        ),
        Container(
          width: 50,
          height: 110,
          decoration: BoxDecoration(
            color: color, // Set the desired color here
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        SizedBox(
          height: 10.0,
        ),
        Container(
          width: 50,
          height: 40,
          decoration: BoxDecoration(
            color: color, // Set the desired color here
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        SizedBox(
          height: 10.0,
        ),
      ],
    );
