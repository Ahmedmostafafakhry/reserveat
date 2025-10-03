import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/layout/Admin_layout/Admin_layout.dart';
import 'package:grad2/moduls/admin/Admin_reserve_login/cubit/reserve_cubit.dart';
import 'package:grad2/moduls/admin/Admin_reserve_login/cubit/reserve_state.dart';
import 'package:grad2/moduls/admin/Admin_reserve_register/register.dart';
import 'package:grad2/moduls/customer/Customer_reserve_login/cubit/reserve_state.dart';
import 'package:grad2/moduls/customer/Customer_reserve_login/reserve.dart';
import 'package:grad2/shared/network/local/cach_helper.dart';

import '../../../components/components.dart';

class AdminLoginScreen extends StatelessWidget {
  var formkey = GlobalKey<FormState>();

  var Emailcontroller = TextEditingController();
  var Passwordcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AdminLoginCubit(),
      child: BlocConsumer<AdminLoginCubit, AdminLoginState>(
        listener: (context, state) {
          if (state is AdminLoginErrorState) {
            ShowToast(text: state.error, state: ToastStates.ERROR);
          }
          if (state is AdminLoginSuccessState) {
            CachHelper.saveData(key: 'AuId', value: state.uId).then((value) {
              navigateAndFinish(context, AdminAppLayout());
            });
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
                    "assets/images/52fb5a69-d9d3-4253-87e0-b109a8033773.jpeg"),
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
                        obscureText: AdminLoginCubit.get(context).isShow,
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
                              Icons.person,
                            ),
                            prefixIconColor: Colors.white,
                            label: const Text(
                              "Password",
                              style: TextStyle(color: Colors.white),
                            ),
                            suffixIcon: (AdminLoginCubit.get(context).isShow)
                                ? InkWell(
                                    onTap: () {
                                      AdminLoginCubit.get(context)
                                          .isShowPassword();
                                    },
                                    child: Icon(
                                      Icons.visibility_off_outlined,
                                      color: Colors.white,
                                    ),
                                  )
                                : InkWell(
                                    onTap: () {
                                      AdminLoginCubit.get(context)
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
                      Row(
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
                                        AdminLoginCubit.get(context)
                                            .AdminUserLogin(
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
                                          AdminRegisterScreen(),
                                    ));
                              },
                              child: Text(
                                "sign up",
                                style: TextStyle(
                                    color: Color.fromARGB(255, 131, 17, 9),
                                    fontSize: 17),
                              ))
                        ],
                      ),
                      Column(
                        children: [
                          TextButton(
                              onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          ReserveLoginScreen(),
                                    ));
                              },
                              child: Text(
                                "Switch to Customer",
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
