import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/components/constants.dart';
import 'package:grad2/layout/Admin_layout/cubit/admin_cubit.dart';
import 'package:grad2/layout/Admin_layout/cubit/admin_state.dart';

class AdminSettingsScreen extends StatelessWidget {
  var nameController = TextEditingController();
  var EmailController = TextEditingController();
  var PhoneController = TextEditingController();

  var typeController = TextEditingController();
  var describtionController = TextEditingController();
  var hoursController = TextEditingController();
  var MinChargeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AdminCubit, AdminStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var MultiImage = AdminCubit.get(context).MultiImage;
        var adminUserModel = AdminCubit.get(context).adminUserModel;
        nameController.text = adminUserModel?.name ?? '';
        EmailController.text = adminUserModel?.email ?? '';
        hoursController.text = adminUserModel?.hours ?? '';
        PhoneController.text = adminUserModel?.phone ?? '';
        typeController.text = adminUserModel?.type ?? '';
        describtionController.text = adminUserModel?.describtion ?? '';

        MinChargeController.text = adminUserModel?.minCharges ?? '';
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20.0),
            child: Form(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                            "${adminUserModel?.name} Settings".toUpperCase(),
                            style:
                                TextStyle(fontSize: 20, color: Colors.black)),
                      ),
                    ],
                  ),
                  Text(
                    "Fill forms to update your resturant".toUpperCase(),
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(color: Colors.black),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  TextFormField(
                    style: TextStyle(color: Colors.black),
                    controller: nameController,
                    keyboardType: TextInputType.name,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'please enter your name';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.person,
                          color: Colors.grey[400],
                        ),
                        prefixIconColor: Colors.white,
                        label: Text(
                          "Name of resturant",
                          style: TextStyle(color: Colors.grey[400]),
                        ),
                        border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            borderSide: BorderSide(color: Colors.black))),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    style: TextStyle(color: Colors.black),
                    controller: EmailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'please enter your email';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.email,
                        ),
                        prefixIconColor: Colors.grey[400],
                        label: Text(
                          "email",
                          style: TextStyle(color: Colors.grey[400]),
                        ),
                        border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            borderSide: BorderSide(color: Colors.black))),
                  ),
                  SizedBox(
                    height: 20,
                  ),

                  TextFormField(
                    style: TextStyle(color: Colors.black),
                    controller: PhoneController,
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'please enter your phone';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.phone,
                        ),
                        prefixIconColor: Colors.grey[400],
                        label: Text(
                          "phone",
                          style: TextStyle(color: Colors.grey[400]),
                        ),
                        border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            borderSide: BorderSide(color: Colors.black))),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    style: TextStyle(color: Colors.black),
                    controller: typeController,
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'please enter your phone';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                        prefixIcon: Icon(Icons.type_specimen),
                        prefixIconColor: Colors.grey[400],
                        label: Text(
                          "type",
                          style: TextStyle(color: Colors.grey[400]),
                        ),
                        border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            borderSide: BorderSide(color: Colors.black))),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    style: TextStyle(color: Colors.black),
                    controller: describtionController,
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'please enter your describtion';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                        prefixIcon: Icon(Icons.description),
                        prefixIconColor: Colors.grey[400],
                        label: Text(
                          "describtion",
                          style: TextStyle(color: Colors.grey[400]),
                        ),
                        border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            borderSide: BorderSide(color: Colors.black))),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  TextFormField(
                    style: TextStyle(color: Colors.black),
                    controller: hoursController,
                    keyboardType: TextInputType.datetime,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'please enter your phone';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                        prefixIcon: Icon(Icons.hourglass_bottom),
                        prefixIconColor: Colors.grey[400],
                        label: Text(
                          "Hours",
                          style: TextStyle(color: Colors.grey[400]),
                        ),
                        border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            borderSide: BorderSide(color: Colors.black))),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  TextFormField(
                    style: TextStyle(color: Colors.black),
                    controller: MinChargeController,
                    keyboardType: TextInputType.datetime,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'please enter your phone';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                        prefixIcon: Icon(Icons.hourglass_bottom),
                        prefixIconColor: Colors.grey[400],
                        label: Text(
                          "Mnimumcharge",
                          style: TextStyle(color: Colors.grey[400]),
                        ),
                        border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            borderSide: BorderSide(color: Colors.black))),
                  ),

                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: GridView.builder(
                      shrinkWrap: true,
                      itemCount: MultiImage.length,
                      itemBuilder: (context, index) {
                        return Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.0),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 2,
                                  blurRadius: 5,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Stack(
                              children: [
                                Image.file(
                                  File(MultiImage[index].path),
                                  fit: BoxFit.cover,
                                ),
                                Positioned(
                                  top: 8.0,
                                  right: 8.0,
                                  child: InkWell(
                                    onTap: () {
                                      AdminCubit.get(context)
                                          .deleteImage(index);
                                    },
                                    child: Icon(
                                      Icons.delete,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ));
                      },
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 10.0,
                        crossAxisSpacing: 10.0,
                      ),
                    ),
                  ),
                  // SizedBox(
                  //   height: 20.0,
                  // ),
                  ElevatedButton(
                    onPressed: () {
                      AdminCubit.get(context).getMultiImage();
                    },
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.blue,
                      // Set the text color
                      padding: EdgeInsets.symmetric(
                          vertical: 16.0, horizontal: 24.0),
                      // Set the padding
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(8.0), // Set the border radius
                      ),
                      elevation: 4.0, // Add elevation
                    ),
                    child: Text(
                      "Pick Your Restaurant Images",
                      style: TextStyle(fontSize: 16.0), // Set the text style
                    ),
                  ),
                  SizedBox(
                    height: 20.0,
                  ),
                  Row(
                    children: [
                      Expanded(
                          child: Column(
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              AdminCubit.get(context).uploadMultiImages(
                                name: nameController.text,
                                email: EmailController.text,
                                phone: PhoneController.text,
                                description: describtionController.text,
                                hours: hoursController.text,
                                type: typeController.text,
                                minCharges: MinChargeController.text,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              foregroundColor: Colors.white,
                              backgroundColor: Colors.blue,
                              // Text color
                              elevation: 5,
                              // Shadow elevation
                              padding: EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 15),
                              // Padding
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    30), // Rounded corners
                              ),
                              textStyle: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            child: Text("Upload Profile"),
                          )

                          // LinearProgressIndicator(),
                        ],
                      )),
                    ],
                  ),

                  SizedBox(
                    height: 15.0,
                  ),
                  ElevatedButton(
                    onPressed: () {
                      AdminCubit.get(context).AdminUserUpdate(
                          name: nameController.text,
                          email: EmailController.text,
                          phone: PhoneController.text,
                          describtion: describtionController.text,
                          hours: hoursController.text,
                          type: typeController.text,
                          minCharges: MinChargeController.text);
                    },
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.green,
                      // Text color
                      elevation: 5,
                      // Shadow elevation
                      padding:
                          EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      // Padding
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(30), // Rounded corners
                      ),
                      textStyle: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    child: Text("Save"),
                  ),SizedBox(
                    height: 15.0,
                  ),
                  ElevatedButton(
                    onPressed: () {
                      SignoutSocial(context);
                    },
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.blue,
                      // Text color
                      elevation: 5,
                      // Shadow elevation
                      padding:
                          EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      // Padding
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(30), // Rounded corners
                      ),
                      textStyle: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    child: Text("logout"),
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
