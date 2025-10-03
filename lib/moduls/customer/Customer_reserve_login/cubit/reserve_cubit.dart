import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/moduls/customer/Customer_reserve_login/cubit/reserve_state.dart';

import '../../../../shared/network/local/cach_helper.dart';

class ReserveLoginCubit extends Cubit<ReserveLoginState> {
  ReserveLoginCubit() : super(ReserveLoginInitialState());

  static ReserveLoginCubit get(context) => BlocProvider.of(context);

  void userLogin({required String email, required String password}) {
    emit(ReserveLoginLoadingState());

    FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password)
        .then((value) {
      print(value.user!.email);
      print(value.user!.uid);

      emit(ReserveLoginSuccessState(value.user!.uid));
    }).catchError((error) {
      emit(ReserveLoginErrorState(error.toString()));
    });
  }

  IconData suffixIcon = Icons.visibility_outlined;
  bool isShow = true;

  void isShowPassword() {
    isShow = !isShow;
    emit(ShowPassLoginStates());
  }
}
