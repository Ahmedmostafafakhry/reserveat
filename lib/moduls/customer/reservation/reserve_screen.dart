import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/layout/Customer_layout/cubit/reserveat_cubit.dart';
import 'package:grad2/layout/Customer_layout/cubit/reserveat_state.dart';
import 'package:transparent_image/transparent_image.dart';

import '../../../models/reservation_app/Reservation_model.dart';

class ReserveScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReserveCubit()
        ..getuserData()
        ..getAdminData()
        ..getUsersRservation(),
      child: BlocConsumer<ReserveCubit, ReserveStates>(
        builder: (context, state) {
          var users = ReserveCubit.get(context).users;

          return SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        "${users.length} Reservation",
                        style: TextStyle(color: Colors.white),
                      )),
                ),
                SizedBox(
                  height: 15.0,
                ),
                Container(
                  child: ListView(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    children: List.generate(
                      users.length,
                      (index) => BuildGridProduct(users[index], context),
                    ),
                  ),
                )
              ],
            ),
          );
        },
        listener: (context, state) {},
      ),
    );
  }
}

Widget BuildGridProduct(ResrvationModel reservationModel, context) => Card(
      margin: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      clipBehavior: Clip.hardEdge,
      elevation: 2,
      child: InkWell(
        onTap: () async {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                backgroundColor: Color.fromARGB(255, 20, 24, 40),
                title: Text(
                  "Reserve Detailes",
                  style: TextStyle(color: Colors.white),
                ),
                content: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Resturant Name:",
                          style: TextStyle(color: Colors.white),
                        ),
                        SizedBox(
                          width: 10.0,
                        ),
                        Expanded(
                          child: Text(
                            "${reservationModel.resturantname}",
                            style: TextStyle(color: Colors.white),
                          ),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          "Date:",
                          style: TextStyle(color: Colors.white),
                        ),
                        SizedBox(
                          width: 10.0,
                        ),
                        Text(
                          "${reservationModel.time}",
                          style: TextStyle(color: Colors.white),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          "Special Request:",
                          style: TextStyle(color: Colors.white),
                        ),
                        SizedBox(
                          width: 10.0,
                        ),
                        Text(
                          "${reservationModel.addsomthing}",
                          style: TextStyle(color: Colors.white),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          "Occasion:",
                          style: TextStyle(color: Colors.white),
                        ),
                        SizedBox(
                          width: 10.0,
                        ),
                        Text(
                          "${reservationModel.occasion}",
                          style: TextStyle(color: Colors.white),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          "Deposit:",
                          style: TextStyle(color: Colors.white),
                        ),
                        SizedBox(
                          width: 10.0,
                        ),
                        Text(
                          "100EGP",
                          style: TextStyle(color: Colors.white),
                        )
                      ],
                    ),
                  ],
                ),
                actions: [TextButton(onPressed: () => Navigator.of(context).pop(), child: Text("ok"))],
              );
            },
          );
        },
        child: Stack(children: [
          FadeInImage.memoryNetwork(
            placeholder: kTransparentImage,
            image: reservationModel.resturantImage!,
            fit: BoxFit.cover,
            height: 200,
            width: double.infinity,
          ),
          Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                color: Colors.black54,
                padding: EdgeInsets.symmetric(
                  horizontal: 5,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      reservationModel.resturantname!,
                      maxLines: 12,
                      textAlign: TextAlign.start,
                      overflow: TextOverflow.ellipsis,
                      softWrap: true,
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                    const SizedBox(
                      height: 2.0,
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: Colors.yellow,
                        ),
                        Icon(Icons.star, color: Colors.yellow),
                        Icon(Icons.star, color: Colors.yellow),
                        Icon(Icons.star, color: Colors.yellow),
                        Icon(Icons.star, color: Colors.yellow),
                      ],
                    ),
                    SizedBox(
                      height: 5.0,
                    ),
                  ],
                ),
              ))
        ]),
      ),
    );
