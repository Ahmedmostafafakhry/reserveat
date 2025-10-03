import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/layout/Customer_layout/cubit/reserveat_cubit.dart';
import 'package:grad2/moduls/admin/Admin_reserve_login/reserve.dart';
import 'package:grad2/moduls/customer/Customer_reserve_login/cubit/reserve_cubit.dart';
import 'package:grad2/moduls/customer/Customer_reserve_login/cubit/reserve_state.dart';
import 'package:grad2/moduls/customer/Customer_reserve_register/register.dart';
import 'package:grad2/shared/network/local/cach_helper.dart';

import '../../../components/components.dart';
import '../../../layout/Customer_layout/reserveat_layout.dart';
import '../forgot_password/forgot_password.dart';

class ReserveLoginScreen extends StatelessWidget {
  var formkey = GlobalKey<FormState>();

  var Emailcontroller = TextEditingController();
  var Passwordcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReserveLoginCubit(),
      child: BlocConsumer<ReserveLoginCubit, ReserveLoginState>(
        listener: (context, state) {
          if (state is ReserveLoginErrorState) {
            ShowToast(text: state.error, state: ToastStates.ERROR);
          }
          if (state is ReserveLoginSuccessState) {
            CachHelper.saveData(key: 'CuId', value: state.uId).then((value) {});

            navigateAndFinish(context, ReserveAppLayout());
          }
        },
        builder: (context, state) {
          return Scaffold(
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
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Reserv",
                              style:
                                  TextStyle(fontSize: 20, color: Colors.white)),
                          Text("Eat",
                              style: TextStyle(
                                  fontSize: 20,
                                  color: Color.fromARGB(255, 131, 17, 9))),
                        ],
                      ),
                      Text(
                        "Login to your account",
                        style: Theme.of(context)
                            .textTheme
                            .bodyLarge
                            ?.copyWith(color: Colors.white),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      TextFormField(
                        controller: Emailcontroller,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'please enter your email';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                            prefixIcon: Icon(
                              Icons.person,
                            ),
                            prefixIconColor: Colors.white,
                            label: const Text(
                              "Email",
                              style: TextStyle(color: Colors.white),
                            ),
                            filled: true,
                            fillColor: Colors.grey.withOpacity(0.3),
                            border: const OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(5)),
                                borderSide: BorderSide(color: Colors.black))),
                      ),
                      SizedBox(
                        height: 15.0,
                      ),
                      TextFormField(
                        obscureText: ReserveLoginCubit.get(context).isShow,
                        controller: Passwordcontroller,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'please enter your password';
                          }
                          return null;
                        },
                        onFieldSubmitted: (value) {
                          if (formkey.currentState!.validate()) {
                            // ReserveLoginCubit.get(context).userLogin(
                            //     email: Emailcontroller.text,
                            //     password: Passwordcontroller.text);
                          }
                        },
                        decoration: InputDecoration(
                            prefixIcon: Icon(
                              Icons.password,
                            ),
                            prefixIconColor: Colors.white,
                            label: const Text(
                              "Password",
                              style: TextStyle(color: Colors.white),
                            ),
                            suffixIcon: (ReserveLoginCubit.get(context).isShow)
                                ? InkWell(
                                    onTap: () {
                                      ReserveLoginCubit.get(context)
                                          .isShowPassword();
                                    },
                                    child: Icon(
                                      Icons.visibility_off_outlined,
                                      color: Colors.white,
                                    ),
                                  )
                                : InkWell(
                                    onTap: () {
                                      ReserveLoginCubit.get(context)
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
                                borderSide: BorderSide(color: Colors.black))),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      InkWell(
                        onTap: () {
                          navigateTo(context, ForgotPasswordScreen());
                        },
                        child: Row(
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text("Forgot Your Password",
                                    style: TextStyle(
                                        fontSize: 15, color: Colors.white)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      ConditionalBuilder(
                          condition: state is! ReserveLoginLoadingState,
                          builder: (context) => Container(
                                width: double.infinity,
                                height: 60,
                                child: ElevatedButton(
                                    style: ButtonStyle(
                                        shape: MaterialStateProperty.all<
                                                RoundedRectangleBorder>(
                                            RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(5))),
                                        backgroundColor:
                                            MaterialStatePropertyAll(
                                                const Color.fromARGB(
                                                    255, 131, 17, 9))),
                                    onPressed: () {
                                      if (formkey.currentState!.validate()) {
                                        ReserveLoginCubit.get(context)
                                            .userLogin(
                                                email: Emailcontroller.text,
                                                password:
                                                    Passwordcontroller.text);
                                      }
                                    },
                                    child: Text(
                                      "log in",
                                      style: TextStyle(
                                          fontSize: 20,
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold),
                                    )),
                              ),
                          fallback: (context) =>
                              Center(child: CircularProgressIndicator())),
                      SizedBox(
                        height: 10,
                      ),
                      Text(
                        "OR",
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                      SizedBox(
                        height: 15.0,
                      ),
                      // ElevatedButton.icon(
                      //   style: ButtonStyle(
                      //       shape: MaterialStateProperty.all<
                      //               RoundedRectangleBorder>(
                      //           RoundedRectangleBorder(
                      //               borderRadius: BorderRadius.circular(5))),
                      //       backgroundColor: MaterialStatePropertyAll(
                      //           Color.fromARGB(255, 71, 84, 201))),
                      //   onPressed: () {},
                      //   label: Text(
                      //     "Continue With Facebook",
                      //     style: TextStyle(fontSize: 20, color: Colors.white),
                      //   ),
                      //   icon: Icon(
                      //     Icons.facebook,
                      //     size: 25,
                      //     color: Colors.white,
                      //   ),
                      // ),
                      SizedBox(
                        height: 15.0,
                      ),
                      // ElevatedButton.icon(
                      //     style: ButtonStyle(
                      //         shape: MaterialStateProperty.all<
                      //                 RoundedRectangleBorder>(
                      //             RoundedRectangleBorder(
                      //                 borderRadius: BorderRadius.circular(5))),
                      //         backgroundColor: MaterialStatePropertyAll(
                      //             Color.fromARGB(255, 71, 84, 201))),
                      //     onPressed: () {},
                      //     label: Text(
                      //       "Continue With Telgram",
                      //       style: TextStyle(fontSize: 20, color: Colors.white),
                      //     ),
                      //     icon: Icon(
                      //       Icons.telegram,
                      //       size: 25,
                      //       color: Colors.white,
                      //     )),
                      SizedBox(
                        height: 10,
                      ),
                      myDivider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "dont have account ",
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                          TextButton(
                              onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          ReserveRegisterScreen(),
                                    ));
                              },
                              child: Text(
                                "sign up",
                                style: TextStyle(
                                    color: Color.fromARGB(255, 131, 17, 9),
                                    fontSize: 12),
                              )),
                        ],
                      ),
                      Column(
                        children: [
                          TextButton(
                              onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => AdminLoginScreen(),
                                    ));
                              },
                              child: Text(
                                "Switch to Owner",
                                style: TextStyle(
                                    color: Color.fromARGB(255, 131, 17, 9),
                                    fontSize: 17),
                              ))
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          ));
        },
      ),
    );
  }
}
