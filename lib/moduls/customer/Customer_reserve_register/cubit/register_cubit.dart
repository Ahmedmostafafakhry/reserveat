import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/moduls/customer/Customer_reserve_register/cubit/register_state.dart';

import '../../../../models/reservation_app/reservation_user_model.dart';

class reserveRgisterCubit extends Cubit<reserveRgisterState> {
  reserveRgisterCubit() : super(reserveRgisterInitialState());

  static reserveRgisterCubit get(context) => BlocProvider.of(context);

  IconData suffixIcon = Icons.visibility_outlined;
  bool isShow = true;

  void isShowPassword() {
    isShow = !isShow;
    emit(ShowPassLoginStates());
  }

  void userRgister({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String DateOfBirth,
  }) {
    emit(reserveRgisterLoadingState());
    FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password)
        .then((value) {
      print(value.user!.email);
      print(value.user!.uid);
      UserCreate(
        name: name,
        email: email,
        phone: phone,
        uId: value.user!.uid,
        DateOfBirth: DateOfBirth,
      );
      emit(reserveCreateUserSuccessState());
    }).catchError((error) {
      emit(reserveRgisterErrorState(error.toString()));
    });
  }

  void UserCreate({
    required String name,
    required String email,
    required String phone,
    required String uId,
    required String DateOfBirth,
  }) {
    ReserveUserModel model = ReserveUserModel(
        name: name,
        email: email,
        phone: phone,
        uId: uId,
        DateOfBirth: DateOfBirth,
        isemailverifaied: false,
        cover:
            'https://img.freepik.com/free-psd/3d-icon-social-media-app_23-2150049569.jpg?t=st=1717037760~exp=1717041360~hmac=591be053025791ddac3600572937939a730ba267ff009b55810c80460f52cf79&w=740');

    FirebaseFirestore.instance
        .collection("customers")
        .doc(uId)
        .set(model.toMap())
        .then((value) {})
        .catchError((error) {
      reserveCreateUserErrorState(error.toString());
    });
  }
}
