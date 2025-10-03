import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/moduls/customer/Customer_reserve_register/cubit/register_state.dart';

import '../../../components/components.dart';
import '../../../layout/Customer_layout/reserveat_layout.dart';
import '../Customer_reserve_login/reserve.dart';
import 'cubit/register_cubit.dart';

class ReserveRegisterScreen extends StatelessWidget {
  ReserveRegisterScreen({super.key});

  var formkey = GlobalKey<FormState>();
  var namecontroller = TextEditingController();
  var emailcontroller = TextEditingController();
  var phonecontroller = TextEditingController();
  var passwordcontroller = TextEditingController();
  var DateOfBirthcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => reserveRgisterCubit(),
        child: BlocConsumer<reserveRgisterCubit, reserveRgisterState>(
          builder: (context, state) {
            return Scaffold(
              extendBodyBehindAppBar: true,
              body: Container(
                width: double.infinity,
                height: double.infinity,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    opacity: 0.4,
                    image: AssetImage(
                        "assets/images/b2e01028-652a-4ad7-9b5d-206d60848a79.jpeg"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Form(
                      key: formkey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Reserv",
                                  style: TextStyle(
                                      fontSize: 20, color: Colors.white)),
                              Text("Eat",
                                  style: TextStyle(
                                      fontSize: 20,
                                      color: Color.fromARGB(255, 131, 17, 9))),
                            ],
                          ),
                          Text(
                            "Create new account",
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
                                ),
                                prefixIconColor: Colors.white,
                                label: const Text(
                                  "name",
                                  style: TextStyle(color: Colors.white),
                                ),
                                filled: true,
                                fillColor: Colors.grey.withOpacity(0.3),
                                border: const OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(5)),
                                    borderSide:
                                        BorderSide(color: Colors.black))),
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
                                prefixIconColor: Colors.white,
                                label: Text(
                                  "email",
                                  style: TextStyle(color: Colors.white),
                                ),
                                filled: true,
                                fillColor: Colors.grey.withOpacity(0.3),
                                border: const OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(5)),
                                    borderSide:
                                        BorderSide(color: Colors.black))),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          TextFormField(
                            obscureText:
                                reserveRgisterCubit.get(context).isShow,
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
                                prefixIconColor: Colors.white,
                                label: Text(
                                  "password",
                                  style: TextStyle(color: Colors.white),
                                ),
                                suffixIcon:
                                    (reserveRgisterCubit.get(context).isShow)
                                        ? InkWell(
                                            onTap: () {
                                              reserveRgisterCubit
                                                  .get(context)
                                                  .isShowPassword();
                                            },
                                            child: Icon(
                                              Icons.visibility_off_outlined,
                                              color: Colors.white,
                                            ),
                                          )
                                        : InkWell(
                                            onTap: () {
                                              reserveRgisterCubit
                                                  .get(context)
                                                  .isShowPassword();
                                            },
                                            child: Icon(
                                              Icons.visibility_outlined,
                                              color: Colors.white,
                                            )),
                                filled: true,
                                fillColor: Colors.grey.withOpacity(0.3),
                                border: const OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(5)),
                                    borderSide:
                                        BorderSide(color: Colors.black))),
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
                                prefixIconColor: Colors.white,
                                label: Text(
                                  "phone",
                                  style: TextStyle(color: Colors.white),
                                ),
                                filled: true,
                                fillColor: Colors.grey.withOpacity(0.3),
                                border: const OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(5)),
                                    borderSide:
                                        BorderSide(color: Colors.black))),
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          TextFormField(
                            controller: DateOfBirthcontroller,
                            keyboardType: TextInputType.datetime,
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
                                prefixIconColor: Colors.white,
                                label: Text(
                                  "Date Of birth",
                                  style: TextStyle(color: Colors.white),
                                ),
                                filled: true,
                                fillColor: Colors.grey.withOpacity(0.3),
                                border: const OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(5)),
                                    borderSide:
                                        BorderSide(color: Colors.black))),
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          ConditionalBuilder(
                              condition: state is! reserveRgisterLoadingState,
                              builder: (context) => Container(
                                    width: double.infinity,
                                    height: 60,
                                    child: ElevatedButton(
                                        style: ButtonStyle(
                                            shape: MaterialStateProperty.all<
                                                    RoundedRectangleBorder>(
                                                RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5))),
                                            backgroundColor:
                                                MaterialStatePropertyAll(
                                                    const Color.fromARGB(
                                                        255, 131, 17, 9))),
                                        onPressed: () {
                                          if (formkey.currentState!
                                              .validate()) {
                                            reserveRgisterCubit
                                                .get(context)
                                                .userRgister(
                                                    email: emailcontroller.text,
                                                    password:
                                                        passwordcontroller.text,
                                                    name: namecontroller.text,
                                                    phone: phonecontroller.text,
                                                    DateOfBirth:
                                                        DateOfBirthcontroller
                                                            .text);
                                          }
                                        },
                                        child: const Text(
                                          "Sign Up",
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
                                        color: Colors.white, fontSize: 8),
                                  )
                                ],
                              ),
                              SizedBox(
                                width: 5.0,
                              ),
                              TextButton(
                                  onPressed: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                ReserveLoginScreen()));
                                  },
                                  child: Text(
                                    "login",
                                    style: TextStyle(
                                        color: Color.fromARGB(255, 131, 17, 9),
                                        fontSize: 12.0),
                                  ))
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
          listener: (context, state) {
            if (state is reserveCreateUserSuccessState) {
              navigateAndFinish(context, ReserveLoginScreen());
            }
          },
        ));
  }
}
