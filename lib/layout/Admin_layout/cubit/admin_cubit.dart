import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/components/constants.dart';
import 'package:grad2/layout/Admin_layout/cubit/admin_state.dart';
import 'package:grad2/models/reservation_app/admin_user_model.dart';
import 'package:grad2/models/reservation_app/comments_model.dart';
import 'package:grad2/moduls/admin/home/home_screen.dart';
import 'package:grad2/moduls/admin/settings/settings_screen.dart';
import 'package:image_picker/image_picker.dart';

import '../../../models/reservation_app/Reservation_model.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;

import '../../../shared/network/local/cach_helper.dart';

// import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;

class AdminCubit extends Cubit<AdminStates> {
  AdminCubit() : super(AdminInitialState());

  static AdminCubit get(context) => BlocProvider.of(context);

  AdminUserModel? adminUserModel;

  Future<void> getAdminData() async {
    auId = await CachHelper.getData(key: "AuId");
    emit(ReserveGetAdminLoadingState());
    await FirebaseFirestore.instance
        .collection("Admin")
        .doc(auId)
        .get()
        .then((value) {
      print(value.data());
      adminUserModel = AdminUserModel.fromJson(value.data());
      emit(ReserveGetAdminSuccessState());
    }).catchError((error) {
      emit(ReserveGetAdminErrorState(error));
    });
  }

  List<ResrvationModel> users = [];

  void getReservations() {
    emit(ReserveGetReservationsLoadingState());

    FirebaseFirestore.instance.collection("Admin").doc(auId).snapshots().listen(
        (adminSnapshot) {
      adminSnapshot.reference.collection("Reservation").snapshots().listen(
          (reservationSnapshot) {
        users.clear(); // Clear the list before adding new data
        for (var element in reservationSnapshot.docs) {
          users.add(ResrvationModel.fromJson(element.data()));
        }
        emit(ReserveGetReservationsSuccessState());
      }, onError: (e) {
        emit(ReserveGetReservationsErrorState(e.toString()));
      });
    }, onError: (e) {
      emit(ReserveGetReservationsErrorState(e.toString()));
    });
  }

  Future<void> deleteReservation(String reserveUid) async {
    print(reserveUid);
    print(auId);
    try {
      var user = FirebaseAuth.instance.currentUser!;
      await FirebaseFirestore.instance
          .collection("Admin")
          .doc(auId)
          .collection("Reservation")
          .doc(reserveUid)
          .delete();
      emit(AdminDeleteState());
    } catch (e) {
      print('Failed to delete reservation: $e');
      emit(AdminDeleteErrorState());
    }
  }

  List<CommentsUserModel> commentUser = [];

  void getComments() {
    emit(ReserveGetCommentsLoadingState());

    FirebaseFirestore.instance.collection("Admin").doc(auId).snapshots().listen(
        (adminSnapshot) {
      adminSnapshot.reference.collection("comments").snapshots().listen(
          (reservationSnapshot) {
        users.clear(); // Clear the list before adding new data
        for (var element in reservationSnapshot.docs) {
          commentUser.add(CommentsUserModel.fromJson(element.data()));
        }
        emit(ReserveGetCommentsSuccessState());
      }, onError: (e) {
        emit(ReserveGetCommentsErrorState(e.toString()));
      });
    }, onError: (e) {
      emit(ReserveGetCommentsErrorState(e.toString()));
    });
  }

  int currentIndex = 0;
  List<Widget> screen = [AdminHomeScreen(), AdminSettingsScreen()];
  List<String> titles = [
    "Home",
    "Settings",
  ];

  void changeBottomNav(int index) {
    currentIndex = index;
    emit(AdminChangeNavbarState());
  }

  Future<void> AdminUserUpdate({
    required String name,
    required String email,
    required String phone,
    required String describtion,
    required String hours,
    required String type,
    List<String>? images,
    required String minCharges,
  }) async {
    AdminUserModel model = AdminUserModel(
        images: images ?? adminUserModel?.images,
        name: name,
        email: email,
        phone: phone,
        isemailverifaied: false,
        describtion: describtion,
        hours: hours,
        type: type,
        cover:
            '${adminUserModel?.images}',
        minCharges: minCharges,
        uId: auId);

    await FirebaseFirestore.instance
        .collection("Admin")
        .doc(auId)
        .update(model.toMap())
        .then((value) {
      getAdminData();
    }).catchError((error) {
      emit(AdminUserErrorState());
    });
  }

  var picker = ImagePicker();

  Future<void> getMultiImage() async {
    final PickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (PickedFile != null) {
      MultiImage.add(File(PickedFile.path));
      print(MultiImage);
      emit(AdminImagesPickedUpdateLoadingState());
    }
  }

  void deleteImage(int index) {
    if (index >= 0 && index < MultiImage.length) {
      MultiImage.removeAt(index);
      print(MultiImage);
      emit(AdminImagesDeleteUpdateLoadingState());
    }
  }

  List<File> MultiImage = [];
  List<String> imageUrls = [];

  Future<void> uploadMultiImages({
    required String name,
    required String email,
    required String phone,
    required String description,
    required String hours,
    required String type,
    required String minCharges,
  }) async {
    for (var img in MultiImage) {
      emit(AdminImagesUpdateLoadingState());

      try {
        var storageRef = firebase_storage.FirebaseStorage.instance
            .ref()
            .child('users/${Uri.file(img.path).pathSegments.last}');

        var uploadTask = storageRef.putFile(img);
        var snapshot = await uploadTask.whenComplete(() {});

        if (snapshot.state == firebase_storage.TaskState.success) {
          var downloadURL = await snapshot.ref.getDownloadURL();
          imageUrls.add(downloadURL);
          AdminUserUpdate(
              name: name,
              email: email,
              phone: phone,
              describtion: description,
              hours: hours,
              type: type,
              minCharges: minCharges,
              images: imageUrls);
          print(downloadURL);
        } else {
          emit(AdminImageUpdateErrorState());
          print('Image upload failed');
        }
      } catch (error) {
        emit(AdminImageUpdateErrorState());
        print('Error uploading image: $error');
      }
    }
  }
}
