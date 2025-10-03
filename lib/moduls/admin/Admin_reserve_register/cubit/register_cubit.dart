import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/models/reservation_app/admin_user_model.dart';
import 'package:grad2/moduls/admin/Admin_reserve_register/cubit/register_state.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;

class AdminRgisterCubit extends Cubit<AdminRgisterState> {
  AdminRgisterCubit() : super(AdminRgisterInitialState());

  static AdminRgisterCubit get(context) => BlocProvider.of(context);

  IconData suffixIcon = Icons.visibility_outlined;
  bool isShow = true;

  void isShowPassword() {
    isShow = !isShow;
    emit(ShowPassLoginStates());
  }

  Future<void> AdminUserRgister({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String describtion,
    required String hours,
    required String type,
    required List<String> images,
    required String minCharges,
    required String urllocation,
    required String cover,
  }) async {
    emit(AdminRgisterLoadingState());
    await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password)
        .then((value) {
      print(value.user!.email);
      print(value.user!.uid);
      AdminUserCreate(
        name: name,
        email: email,
        phone: phone,
        uId: value.user!.uid,
        describtion: describtion,
        hours: hours,
        type: type,
        images: images,
        minCharges: minCharges,
        urllocation: urllocation,
        cover: cover,
      );
      emit(AdminCreateUserSuccessState());
    }).catchError((error) {
      emit(AdminRgisterErrorState(error.toString()));
      print(error);
    });
  }

  void AdminUserCreate({
    required String name,
    required String email,
    required String phone,
    required String uId,
    required String describtion,
    required String hours,
    required String type,
    required List<String> images,
    required String minCharges,
    required String urllocation,
    required String cover,
  }) {
    AdminUserModel model = AdminUserModel(
      urllocation: urllocation,
      images: images,
      name: name,
      email: email,
      phone: phone,
      uId: uId,
      isemailverifaied: false,
      describtion: describtion,
      hours: hours,
      type: type,
      cover: cover,
      minCharges: minCharges,
    );

    FirebaseFirestore.instance
        .collection("Admin")
        .doc(uId)
        .set(model.toMap())
        .then((value) {})
        .catchError((error) {
      AdminCreateUserErrorState(error.toString());
    });
  }

  var picker = ImagePicker();
  File? ProfileImage;

  Future<void> getProfileImage() async {
    final PickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (PickedFile != null) {
      ProfileImage = File(PickedFile.path);
      // ProfileImage!.add(File(PickedFile.path));
      print(ProfileImage);
      emit(AdminImagesPickedLoadingState());
    }
  }

  File? coverImage;

  Future<void> getCoverImage() async {
    final PickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (PickedFile != null) {
      coverImage = File(PickedFile.path);
      // coverImage!.add(File(PickedFile.path));
      print(coverImage);
      emit(AdminCoverPickedLoadingState());
    }
  }

  String cover = '';

  void uploadCoverImage({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String description,
    required String hours,
    required String type,
    required String minCharges,
    required String urllocation,
  }) {
    emit(AdminUserRgisterLoadingState());
    firebase_storage.FirebaseStorage.instance
        .ref()
        .child('cover/${Uri.file(coverImage!.path).pathSegments.last}')
        .putFile(coverImage!)
        .then((value) {
      value.ref.getDownloadURL().then((value) {
        print(value);
        emit(SocialUploadCoverImageSuccessState());
        uploadMultiImages(
            name: name,
            email: email,
            password: password,
            phone: phone,
            description: description,
            hours: hours,
            type: type,
            minCharges: minCharges,
            urllocation: urllocation,
            cover: value);
      }).catchError((error) {
        emit(SocialUploadCoverImageErrorState());
        print(error);
      });
    }).catchError((error) {
      emit(SocialUploadCoverImageErrorState());
      print(error);
    });
  }

  Future<void> getMultiImage() async {
    final PickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (PickedFile != null) {
      MultiImage.add(File(PickedFile.path));
      print(MultiImage);
      emit(AdminImagesPickedLoadingState());
    }
  }

  void deleteImage(int index) {
    if (index >= 0 && index < MultiImage.length) {
      MultiImage.removeAt(index);
      print(MultiImage);
      emit(AdminImagesDeleteLoadingState());
    }
  }

  List<File> MultiImage = [];
  List<String> imageUrls = [];

  Future<void> uploadMultiImages({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String description,
    required String hours,
    required String type,
    required String minCharges,
    required String urllocation,
    required String cover,
  }) async {
    for (var img in MultiImage) {
      emit(AdminUserRgisterLoadingState());

      try {
        var storageRef = firebase_storage.FirebaseStorage.instance
            .ref()
            .child('users/${Uri.file(img.path).pathSegments.last}');

        var uploadTask = storageRef.putFile(img);
        var snapshot = await uploadTask.whenComplete(() {});

        if (snapshot.state == firebase_storage.TaskState.success) {
          var downloadURL = await snapshot.ref.getDownloadURL();
          imageUrls.add(downloadURL);
          print(downloadURL);
        } else {
          emit(SocialUploadProfileImageErrorState());
          print('Image upload failed');
        }
      } catch (error) {
        emit(SocialUploadProfileImageErrorState());
        print('Error uploading image: $error');
      }
    }

    await AdminUserRgister(
      name: name,
      email: email,
      password: password,
      phone: phone,
      hours: hours,
      type: type,
      images: imageUrls,
      describtion: description,
      minCharges: minCharges,
      urllocation: urllocation,
      cover: cover,
    );
  }
}
