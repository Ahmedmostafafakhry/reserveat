import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/components/constants.dart';
import 'package:grad2/layout/Admin_layout/cubit/admin_cubit.dart';
import 'package:grad2/layout/Customer_layout/cubit/reserveat_cubit.dart';
import 'package:grad2/layout/Customer_layout/cubit/reserveat_state.dart';
import 'package:grad2/layout/Customer_layout/reserveat_layout.dart';
import 'package:grad2/models/reservation_app/admin_user_model.dart';
import 'package:grad2/moduls/customer/Customer_reserve_login/reserve.dart';
import 'package:grad2/moduls/customer/reserve_onboarding/on_boarding_screen.dart';

import 'package:grad2/shared/bloc_observer.dart';
import 'package:grad2/shared/network/local/cach_helper.dart';
import 'package:grad2/shared/network/remote/dio_helper.dart';

import 'components/components.dart';
import 'layout/Admin_layout/Admin_layout.dart';
import 'moduls/admin/Admin_reserve_login/reserve.dart';
import 'moduls/customer/checkout_payment/checkout_payment.dart';
import 'moduls/customer/invoice/invoice.dart';
import 'moduls/customer/make_reservation/make_reservation_screen2.dart';
import 'moduls/customer/settings/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
      options: const FirebaseOptions(
          apiKey: "AIzaSyCIaJlmxhpoOFG7euqwIwobzpJjm9OvXXQ",
          appId: "1:1041875823519:android:6757344de8ab45d2b86baa",
          messagingSenderId: "1041875823519",
          projectId: "grad2-e901c",
          storageBucket: "grad2-e901c.appspot.com"));
  Bloc.observer = MyBlocObserver();

  await CachHelper.init();
  Widget widget;
  auId = await CachHelper.getData(key: "AuId");
  cuId = await CachHelper.getData(key: 'CuId');
  bool? onboradingcustomer =
      await CachHelper.getData(key: 'onBoardingcutsomer');
  bool? onboradingowner = await CachHelper.getData(key: 'onBoardingowner');

  if (onboradingcustomer != null) {
    if (cuId != null)
      widget = ReserveAppLayout();
    else
      widget = ReserveLoginScreen();
  } else {
    widget = OnBoardingScreenApp();
  }

  // if (onboradingowner != null) {
  //   if (auId != null)
  //     widget = AdminAppLayout();
  //   else
  //     widget = AdminLoginScreen();
  // } else {
  //   widget = OnBoardingScreenApp();
  // }



  runApp(MyApp(
    startWidget: widget,
  ));
}

class MyApp extends StatelessWidget {
  final Widget? startWidget;

  MyApp({this.startWidget});

  // AdminUserModel? adminUserModel;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: LightTheme,
        // darkTheme: darkTheme,
        home: OnBoardingScreenApp());
  }
}
