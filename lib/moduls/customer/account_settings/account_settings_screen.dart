import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/layout/Customer_layout/cubit/reserveat_cubit.dart';
import 'package:grad2/layout/Customer_layout/cubit/reserveat_state.dart';

import '../../../shared/styles/icon_broken.dart';

class account_settings_Screen extends StatelessWidget {
  var nameController = TextEditingController();
  var EmailController = TextEditingController();
  var PhoneController = TextEditingController();
  var DateOfBirthController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReserveCubit()..getuserData(),
      child: BlocConsumer<ReserveCubit, ReserveStates>(
        builder: (context, state) {
          var profileImage = ReserveCubit.get(context).ProfileImage;
          var userModel = ReserveCubit.get(context).userModel;

          nameController.text = userModel?.name ?? '';
          EmailController.text = userModel?.email ?? '';
          PhoneController.text = userModel?.phone ?? '';
          DateOfBirthController.text = userModel?.DateOfBirth ?? '';

          return Scaffold(
              appBar: PreferredSize(
                preferredSize: Size.fromHeight(150.0),
                // Set the preferred height here
                child: AppBar(
                  backgroundColor: Color.fromARGB(255, 134, 11, 9),
                  flexibleSpace: Container(
                    padding: const EdgeInsets.symmetric(vertical: 30.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            InkWell(
                              onTap: () {
                                ReserveCubit.get(context).getProfileImage();
                              },
                              child: Stack(
                                alignment: AlignmentDirectional.bottomEnd,
                                children: [
                                  CircleAvatar(
                                    radius: 55.0,
                                    backgroundColor: Theme.of(context)
                                        .scaffoldBackgroundColor,
                                    child: CircleAvatar(
                                        radius: 50.0,
                                        backgroundImage: profileImage == null
                                            ? NetworkImage(
                                                "${userModel?.cover}")
                                            : FileImage(profileImage)
                                                as ImageProvider<Object>?),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 20.0),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              // Align text to the start
                              children: [
                                Text(
                                  "${userModel?.name?.toUpperCase() ?? ''}",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              body: Padding(
                padding: const EdgeInsets.all(30.0),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      if (ReserveCubit.get(context).ProfileImage != null)
                        Row(
                          children: [
                            if (ReserveCubit.get(context).ProfileImage != null)
                              Expanded(
                                  child: Column(
                                children: [
                                  ElevatedButton(
                                      onPressed: () {
                                        ReserveCubit.get(context)
                                            .uploadProfileImage(
                                                name: nameController.text,
                                                phone: PhoneController.text,
                                                email: EmailController.text,
                                                dateofbirth:
                                                    DateOfBirthController.text);
                                      },
                                      child: Text("upload profiel"))
                                  // LinearProgressIndicator(),
                                ],
                              )),
                          ],
                        ),
                      TextFormField(
                        controller: nameController,
                        validator: (String? value) {
                          if (value!.isEmpty) {
                            return 'Username must not be empty';
                          }
                        },
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          label: Text(
                            "Username",
                            style: TextStyle(
                              color: Colors.grey[300],
                            ),
                          ),
                          prefixIcon: Icon(
                            IconBroken.User,
                            color: Colors.grey[300],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 15.0,
                      ),
                      TextFormField(
                        controller: EmailController,
                        validator: (String? value) {
                          if (value!.isEmpty) {
                            return 'Email must not be empty';
                          }
                        },
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          label: Text(
                            "Enter your Email",
                            style: TextStyle(
                              color: Colors.grey[300],
                            ),
                          ),
                          prefixIcon: Icon(
                            Icons.email,
                            color: Colors.grey[300],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 15.0,
                      ),
                      TextFormField(
                        controller: PhoneController,
                        validator: (String? value) {
                          if (value!.isEmpty) {
                            return 'Phone must not be empty';
                          }
                        },
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          label: Text(
                            "Enter Your Phone Number",
                            style: TextStyle(
                              color: Colors.grey[300],
                            ),
                          ),
                          prefixIcon: Icon(
                            Icons.phone,
                            color: Colors.grey[300],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 15.0,
                      ),
                      TextFormField(
                        controller: DateOfBirthController,
                        validator: (String? value) {
                          if (value!.isEmpty) {
                            return 'Date of birth must not be empty';
                          }
                        },
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          label: Text(
                            "Date of birth",
                            style: TextStyle(
                              color: Colors.grey[300],
                            ),
                          ),
                          prefixIcon: Icon(
                            Icons.date_range,
                            color: Colors.grey[300],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 30.0,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                                style: ButtonStyle(
                                    shape: MaterialStateProperty.all<
                                            RoundedRectangleBorder>(
                                        RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(10))),
                                    backgroundColor: MaterialStatePropertyAll(
                                        const Color.fromARGB(
                                            255, 124, 133, 9))),
                                onPressed: () {
                                  ReserveCubit.get(context).updateUser(
                                      name: nameController.text,
                                      email: EmailController.text,
                                      phone: PhoneController.text,
                                      dateofbirth: DateOfBirthController.text);
                                },
                                child: Text(
                                  "Save",
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                )),
                          ),
                          SizedBox(
                            width: 10.0,
                          ),
                          Expanded(
                            child: ElevatedButton(
                                style: ButtonStyle(
                                    shape: MaterialStateProperty.all<
                                            RoundedRectangleBorder>(
                                        RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(10))),
                                    backgroundColor: MaterialStatePropertyAll(
                                        const Color.fromARGB(255, 131, 17, 9))),
                                onPressed: () {},
                                child: Text(
                                  "Cancel",
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                )),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ));
        },
        listener: (context, state) {},
      ),
    );
  }
}
