import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/moduls/admin/Admin_reserve_login/cubit/reserve_state.dart';

class AdminLoginCubit extends Cubit<AdminLoginState> {
  AdminLoginCubit() : super(AdminLoginInitialState());

  static AdminLoginCubit get(context) => BlocProvider.of(context);

  IconData suffixIcon = Icons.visibility_outlined;
  bool isShow = true;

  void isShowPassword() {
    isShow = !isShow;
    emit(ShowPassLoginStates());
  }

  void AdminUserLogin({required String email, required String password}) {
    emit(AdminLoginLoadingState());
    FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password)
        .then((value) {
      print(value.user!.email);
      print(value.user!.uid);

      emit(AdminLoginSuccessState(value.user!.uid));
    }).catchError((error) {
      emit(AdminLoginErrorState(error.toString()));
    });
  }
}
