import 'dart:io';

import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/layout/Admin_layout/Admin_layout.dart';
import 'package:grad2/layout/Admin_layout/cubit/admin_cubit.dart';
import 'package:grad2/moduls/admin/Admin_reserve_login/reserve.dart';
import 'package:grad2/moduls/admin/Admin_reserve_register/cubit/register_state.dart';

import '../../../components/components.dart';
import 'cubit/register_cubit.dart';
// import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;

class AdminRegisterScreen extends StatelessWidget {
  AdminRegisterScreen({super.key});

  var formkey = GlobalKey<FormState>();

  var namecontroller = TextEditingController();

  var emailcontroller = TextEditingController();

  var phonecontroller = TextEditingController();

  var passwordcontroller = TextEditingController();

  var describtioncontroller = TextEditingController();

  var typecontroller = TextEditingController();

  var hourscontroller = TextEditingController();
  var MinCharges = TextEditingController();
  var urllocationcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => AdminRgisterCubit(),
        child: BlocConsumer<AdminRgisterCubit, AdminRgisterState>(
          builder: (context, state) {
            var MultiImage = AdminRgisterCubit.get(context).MultiImage;
            var coverImage = AdminRgisterCubit.get(context).coverImage;

            return Scaffold(
                body: Container(
              width: double.infinity,
              height: double.infinity,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  opacity: 0.5,
                  image: AssetImage(
                      "assets/images/52fb5a69-d9d3-4253-87e0-b109a8033773.jpeg"),
                  fit: BoxFit.cover,
                ),
              ),
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Form(
                    key: formkey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 30.0,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text("Get Started",
                                style: TextStyle(
                                    fontSize: 20, color: Colors.white)),
                          ],
                        ),
                        Text(
                          "Fill forms to register your resturant",
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(color: Colors.white),
                        ),
                        SizedBox(
                          height: 30,
                        ),
                        TextFormField(
                          controller: namecontroller,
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
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20)),
                                  borderSide: BorderSide(color: Colors.black))),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                          controller: emailcontroller,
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
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20)),
                                  borderSide: BorderSide(color: Colors.black))),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                          obscureText: AdminRgisterCubit.get(context).isShow,
                          controller: passwordcontroller,
                          keyboardType: TextInputType.visiblePassword,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'please enter your password';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                              prefixIcon: Icon(
                                Icons.password,
                              ),
                              prefixIconColor: Colors.grey[400],
                              label: Text(
                                "password",
                                style: TextStyle(color: Colors.grey[400]),
                              ),
                              suffixIcon:
                                  (AdminRgisterCubit.get(context).isShow)
                                      ? InkWell(
                                          onTap: () {
                                            AdminRgisterCubit.get(context)
                                                .isShowPassword();
                                          },
                                          child: Icon(
                                            Icons.visibility_off_outlined,
                                            color: Colors.white,
                                          ),
                                        )
                                      : InkWell(
                                          onTap: () {
                                            AdminRgisterCubit.get(context)
                                                .isShowPassword();
                                          },
                                          child: Icon(
                                            Icons.visibility_outlined,
                                            color: Colors.white,
                                          )),
                              border: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20)),
                                  borderSide: BorderSide(color: Colors.black))),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                          controller: phonecontroller,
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
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20)),
                                  borderSide: BorderSide(color: Colors.black))),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                          controller: typecontroller,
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
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20)),
                                  borderSide: BorderSide(color: Colors.black))),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                          controller: describtioncontroller,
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
                                "Description",
                                style: TextStyle(color: Colors.grey[400]),
                              ),
                              border: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20)),
                                  borderSide: BorderSide(color: Colors.black))),
                        ),
                        SizedBox(
                          height: 30,
                        ),
                        TextFormField(
                          controller: hourscontroller,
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
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20)),
                                  borderSide: BorderSide(color: Colors.black))),
                        ),
                        SizedBox(
                          height: 30,
                        ),
                        TextFormField(
                          controller: MinCharges,
                          keyboardType: TextInputType.datetime,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'please enter your phone';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                              prefixIcon: Icon(Icons.money),
                              prefixIconColor: Colors.grey[400],
                              label: Text(
                                "Minimumcharge",
                                style: TextStyle(color: Colors.grey[400]),
                              ),
                              border: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20)),
                                  borderSide: BorderSide(color: Colors.black))),
                        ),
                        SizedBox(
                          height: 30,
                        ),
                        TextFormField(
                          controller: urllocationcontroller,
                          keyboardType: TextInputType.url,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'please enter your location';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                              prefixIcon: Icon(Icons.location_city),
                              prefixIconColor: Colors.grey[400],
                              label: Text(
                                "Insert your location",
                                style: TextStyle(color: Colors.grey[400]),
                              ),
                              border: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20)),
                                  borderSide: BorderSide(color: Colors.black))),
                        ),
                        SizedBox(height: 20.0,),
                        InkWell(
                          onTap: () {
                            AdminRgisterCubit.get(context).getCoverImage();
                          },
                          child: Container(
                            height: 140.0,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(4.0),
                                  topRight: Radius.circular(4.0),
                                ),
                                image: DecorationImage(
                                    image: coverImage == null
                                        ? const NetworkImage(
                                            "https://upload.wikimedia.org/wikipedia/commons/9/9e/Plus_symbol.svg")
                                        : FileImage(coverImage)
                                            as ImageProvider<Object>,
                                    fit: BoxFit.cover)),
                          ),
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
                                            AdminRgisterCubit.get(context)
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
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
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
                            AdminRgisterCubit.get(context).getMultiImage();
                          },
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.white,
                            backgroundColor: Colors.blue,
                            // Set the text color
                            padding: EdgeInsets.symmetric(
                                vertical: 16.0, horizontal: 24.0),
                            // Set the padding
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                  8.0), // Set the border radius
                            ),
                            elevation: 4.0, // Add elevation
                          ),
                          child: Text(
                            "Pick Your Restaurant Images",
                            style:
                                TextStyle(fontSize: 16.0), // Set the text style
                          ),
                        ),

                        SizedBox(
                          height: 20.0,
                        ),

                        ConditionalBuilder(
                            condition: state is! AdminRgisterLoadingState,
                            builder: (context) => Container(
                                  width: double.infinity,
                                  height: 60,
                                  child: ElevatedButton(
                                      style: ButtonStyle(
                                          shape: MaterialStateProperty.all<
                                                  RoundedRectangleBorder>(
                                              RoundedRectangleBorder(
                                                  borderRadius: BorderRadius
                                                      .circular(5))),
                                          backgroundColor:
                                              MaterialStatePropertyAll(
                                                  const Color.fromARGB(
                                                      255, 131, 17, 9))),
                                      onPressed: () {
                                        if (formkey.currentState!.validate()) {
                                          AdminRgisterCubit.get(context)
                                              .uploadCoverImage(
                                            hours: hourscontroller.text,
                                            type: typecontroller.text,
                                            email: emailcontroller.text,
                                            password: passwordcontroller.text,
                                            name: namecontroller.text,
                                            phone: phonecontroller.text,
                                            description:
                                                describtioncontroller.text,
                                            minCharges: MinCharges.text,
                                            urllocation:
                                                urllocationcontroller.text,
                                          );
                                        }
                                      },
                                      child: const Text(
                                        "Submit",
                                        style: TextStyle(
                                            fontSize: 20,
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold),
                                      )),
                                ),
                            fallback: (context) =>
                                Center(child: CircularProgressIndicator())),
                        SizedBox(
                          height: 15.0,
                        ),
                        myDivider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Already have an account?",
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 12.0),
                                )
                              ],
                            ),
                            SizedBox(
                              width: 5.0,
                            ),

                          ],
                        ),TextButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          AdminLoginScreen()));
                            },
                            child: Text(
                              "login",
                              style: TextStyle(
                                  color: Colors.red, fontSize: 12.0),
                            ))
                      ],
                    ),
                  ),
                ),
              ),
            ));
          },
          listener: (context, state) {
            if (state is AdminCreateUserSuccessState) {
              navigateAndFinish(context, AdminLoginScreen());
            }
          },
        ));
  }
}
