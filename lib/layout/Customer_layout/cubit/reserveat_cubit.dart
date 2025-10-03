import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/components/constants.dart';
import 'package:grad2/layout/Customer_layout/cubit/reserveat_state.dart';
import 'package:grad2/models/reservation_app/admin_user_model.dart';
import 'package:grad2/models/reservation_app/categories_user_model.dart';
import 'package:grad2/models/reservation_app/comments_model.dart';
import 'package:grad2/models/reservation_app/occasions_user_model.dart';
import 'package:grad2/models/reservation_app/reservation_user_model.dart';

import 'package:grad2/moduls/customer/home/home_screen.dart';
import 'package:grad2/moduls/customer/reservation/reserve_screen.dart';
import 'package:grad2/moduls/customer/save/save_screen.dart';
import 'package:grad2/moduls/customer/settings/settings_screen.dart';
import 'package:image_picker/image_picker.dart';

import '../../../models/reservation_app/Reservation_model.dart';
import '../../../models/reservation_app/favorit_user_model.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;

import '../../../shared/network/local/cach_helper.dart';

class ReserveCubit extends Cubit<ReserveStates> {
  ReserveCubit() : super(ReserveInitialState());

  static ReserveCubit get(context) => BlocProvider.of(context);
  String dropdownValue = '1';
  var item = [
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '8',
    '9',
    '10',
    '11',
    '12',
    '13',
    '14',
    '15',
  ];
  String dropdownValuespecial = 'birthday';
  var itemspecial = [
    'birthday',
    'Date',
    'anniversary',
    'Special occasion',
    'Business meal',
  ];
  String? adminUid = '';
  String? reserveUid = "";
  ReserveUserModel? userModel;
  String? time;
  ResrvationModel? resrvationModel;

  Color? whitColor1 = Colors.white;
  Color? whitColor2 = Colors.white;
  Color? whitColor3 = Colors.white;
  Color? whitColor4 = Colors.white;
  Color? whitColor5 = Colors.white;
  Color? whitColor6 = Colors.white;
  Color? whitColor7 = Colors.white;
  Color? whitColor8 = Colors.white;
  String? favoriteId = '';
  Color favColor = Colors.grey;

// customer----------------------------------------------------------------------

  Future<void> getuserData() async {
    // var user=FirebaseAuth.instance.currentUser;
    cuId = await CachHelper.getData(key: 'CuId');
    emit(ReserveGetUserLoadingState());
    await FirebaseFirestore.instance
        .collection("customers")
        .doc(cuId)
        .get()
        .then((value) {
      print(value.data());
      userModel = ReserveUserModel.fromJson(value.data());

      emit(ReserveGetUserSuccessState());
    }).catchError((error) {
      emit(ReserveGetUserErrorState(error));
    });
  }

  void updateUser({
    required String name,
    required String email,
    required String phone,
    required String dateofbirth,
    String? cover,
  }) {
    ReserveUserModel model = ReserveUserModel(
      name: name,
      email: email,
      phone: phone,
      uId: userModel!.uId,
      isemailverifaied: false,
      cover: cover ?? userModel?.cover,
    );

    FirebaseFirestore.instance
        .collection("customers")
        .doc(userModel!.uId)
        .update(model.toMap())
        .then((value) {
      getuserData();
    }).catchError((error) {
      emit(UserUpdateErrorState());
      print(error);
    });
  }

  File? ProfileImage;
  final picker = ImagePicker();

  Future<void> getProfileImage() async {
    final PickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (PickedFile != null) {
      ProfileImage = File(PickedFile.path);
      emit(UserProfileImagePickedSuccessState());
    } else {
      print("no image selected ");
      emit(UserProfileImagePickedErrorState());
    }
  }

  void uploadProfileImage({
    required String name,
    required String email,
    required String phone,
    required String dateofbirth,
  }) {
    emit(UserUpdateLoadingState());
    firebase_storage.FirebaseStorage.instance
        .ref()
        .child('customers/${Uri.file(ProfileImage!.path).pathSegments.last}')
        .putFile(ProfileImage as File)
        .then((value) {
      value.ref.getDownloadURL().then((value) {
        emit(UserUploadProfileImageSuccessState());
        updateUser(
          name: name,
          email: email,
          phone: phone,
          dateofbirth: dateofbirth,
          cover: value,
        );
      }).catchError((error) {
        emit(UserUploadProfileImageErrorState());
        print(error);
      });
    }).catchError((error) {
      emit(UserUploadProfileImageErrorState());
      print(error);
    });
  }

  // customer----------------------------------------------------------------------

  int currentIndex = 0;
  List<Widget> screen = [
    HomeScreen(),
    SaveScreen(),
    ReserveScreen(),
    // SettingsScreen()
  ];
  List<String> titles = [
    "ReservEat",
    "Save",
    "Reservation",
    // "Settings",
  ];

  void changeBottomNav(int index) {
    if (index == 3)
      emit(SettingsState());
    else
      currentIndex = index;
    emit(ReserveChangeNavbarState());
  }

  List<AdminUserModel> admin = [];
  List<String> adminId = [];
  List<CommentsUserModel> comments = [];
  List<ResrvationModel> users = [];

  void getAdminData() {
    FirebaseFirestore.instance.collection('Admin').get().then((value) {
      value.docs.forEach((element) {
        adminId.add(element.id);
        admin.add(AdminUserModel.fromJson(element.data()));
      });
      emit(ReserveGetAdminDataSuccessState());
    }).catchError((error) {
      emit(ReserveGetAdminDataErrorState(error.toString()));
      print(error);
    });
  }

  void getUsersRservation() {
    emit(GetUserReserLoadingState());

    FirebaseFirestore.instance.collection('Admin').get().then((value) {
      value.docs.forEach((element) {
        element.reference.collection('Reservation').get().then((value) {
          value.docs.forEach((element) {
            if (element.data()['customerId'] == userModel!.uId)
              users.add(ResrvationModel.fromJson(element.data()));
            print(users.length);
          });
          emit(GetUserReserSuccessState());
        }).catchError((e) {
          emit(GetUserReserErrortate(e.toString()));
        });
      });
    }).catchError((e) {
      emit(GetUserReserErrortate(e.toString()));
    });
  }

// related to comments in reseturantdetailes screen--------------------------------------------------
  void Comment({required String text, required String? adminId}) {
    if (userModel == null) {
      emit(ReserveCreateCommentErrorState());
      print('userModel is null');
      return;
    }

    if (adminId == null) {
      emit(ReserveCreateCommentErrorState());
      print('adminId is null');
      return;
    }

    emit(ReserveCreateCommentLodaingState());

    CommentsUserModel model = CommentsUserModel(
      comments: text,
      customerName: userModel!.name,
      image: userModel!.cover,
      // time: DateTime.now(),
    );

    FirebaseFirestore.instance
        .collection("Admin")
        .doc(adminId)
        .collection('comments')
        .add(model.toMap())
        .then((value) {
      emit(ReserveCreateCommentSuccessState());
    }).catchError((error) {
      emit(ReserveCreateCommentErrorState());
      print(error);
    });
  }

  Future<void> getComment({required String? adminId}) async {
    emit(ReserveGetCommentLodingState());

    FirebaseFirestore.instance
        .collection("Admin")
        .doc(adminId) // Assuming adminId is defined somewhere in your code
        .collection('comments')
        .snapshots()
        .listen((querySnapshot) {
      // Clear the comments list to avoid duplicates
      comments.clear();

      // Iterate through each document in the 'comments' subcollection
      querySnapshot.docs.forEach((doc) {
        // Convert each document data into CommentsUserModel and add to comments list
        comments.add(CommentsUserModel.fromJson(doc.data()));
      });

      // Emit success state after fetching all comment documents
      emit(ReserveGetCommentSuccessState());
    }, onError: (error) {
      // Handle error if any
      emit(ReserveGetCommentErrorState());
      print(error);
    });
  }

  CommentsUserModel? commentsUserModel;

  List<CategoriesUserModel> category = [];

  void getCategories() {
    FirebaseFirestore.instance.collection('categories').get().then((value) {
      value.docs.forEach((element) {
        // print(element.data());
        category.add(CategoriesUserModel.fromJson(element.data()));
      });
      emit(ReserveGetCtegorySuccessState());
    }).catchError((error) {
      emit(ReserveGetCtegoryErrorState(error.toString()));
      print(error);
    });
  }

  List<OccasionsUserModel> Occasions = [];

  void getOccasions() {
    FirebaseFirestore.instance.collection('occasions').get().then((value) {
      value.docs.forEach((element) {
        // print(element.data());
        Occasions.add(OccasionsUserModel.fromJson(element.data()));
      });
      emit(ReserveGetCtegorySuccessState());
    }).catchError((error) {
      emit(ReserveGetCtegoryErrorState(error.toString()));
      print(error);
    });
  }

// related to make reservation screen--------------------------------------------------------------
  void dropdownMenue(String? value) {
    dropdownValue = value!;
    emit(ReserveChangeDropDownState());
  }

  void dropdownMenue2(String? value) {
    dropdownValuespecial = value!;
    emit(ReserveChangeDropDownSpecialState());
  }

  void showDateGraduation(BuildContext context, String dateC) async {
    emit(LoadingDateState());

    // Show date picker
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2026),
    );

    if (date != null) {
      // Show time picker
      TimeOfDay? time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (time != null) {
        // Combine date and time
        final DateTime dateTime = DateTime(
          date.year,
          date.month,
          date.day,
          time.hour,
          time.minute,
        );

        // Update dateC with combined date and time
        dateC = dateTime.toString();

        // Emit success state
        emit(SuccessGraduationDateState(dateC));
      } else {
        // Emit success state with only date if time is not selected
        dateC = date.toString().split(" ")[0];
        emit(SuccessGraduationDateState(dateC));
      }
    } else {
      // Handle the case when the date is not selected
      emit(DateNotSlectedState("Date not selected"));
    }
  }

  // Reservation-----------------------------------------------------------------------------

  getReservation(String adminuidv, String timev) async {
    emit(ColorReservationLoadingState());
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("Admin")
          .doc(adminuidv)
          .collection('Reservation')
          .where("time", isEqualTo: timev)
          .get();
      print("shhab$timev");
      print("shehab$adminuidv");
      for (var doc in querySnapshot.docs) {
        if (doc.exists) {
          if (doc['colorTable1'] == true) {
            whitColor1 = Colors.red;
            emit(ColorReservationSuccessState());
          }
          if (doc['colorTable2'] == true) {
            whitColor2 = Colors.red;
            emit(ColorReservationSuccessState());
          }
          if (doc['colorTable3'] == true) {
            whitColor3 = Colors.red;
            emit(ColorReservationSuccessState());
          }
          if (doc['colorTable4'] == true) {
            whitColor4 = Colors.red;
            emit(ColorReservationSuccessState());
          }
          if (doc['colorTable5'] == true) {
            whitColor5 = Colors.red;
            emit(ColorReservationSuccessState());
          }
          if (doc['colorTable6'] == true) {
            whitColor6 = Colors.red;
            emit(ColorReservationSuccessState());
          }
          if (doc['colorTable7'] == true) {
            whitColor7 = Colors.red;
            emit(ColorReservationSuccessState());
          }
          if (doc['colorTable8'] == true) {
            whitColor8 = Colors.red;
            emit(ColorReservationSuccessState());
          }
        }
      }
    } catch (e) {
      emit(ColorReservationErrorState());
      print(e);
    }
  }

  updateTable1(String reserveUid, String adminuidv, String timev, String table,
      String colorTable, Color color) async {
    try {
      await FirebaseFirestore.instance
          .collection("Admin")
          .doc(adminuidv)
          .collection('Reservation')
          .doc(reserveUid)
          .get()
          .then((doc) async {
        if (doc[table] != true) {
          await FirebaseFirestore.instance
              .collection("Admin")
              .doc(adminuidv)
              .collection('Reservation')
              .doc(reserveUid)
              .update({table: true, colorTable: true});
          color = Colors.red;
          getReservation(adminuidv, timev);
          emit(UpdateReservationSuccessState());
        }
      }).catchError((e) {
        emit(UpdateReservationErrorState(e.toString()));
      });

      print(timev);
    } catch (error) {
      emit(UpdateReservationErrorState(error.toString()));
      print(error.toString());
    }
  }

  void makeReservation({
    required String? size,
    required String time,
    required String addsomthing,
    required String? occasion,
    required String? adminId,
    required String? resturantname,
    required String? resturantImage,
  }) async {
    ResrvationModel model = ResrvationModel(
      customerId: userModel!.uId,
      adminId: adminId,
      customername: userModel!.name,
      reservationUid: "",
      resturantname: resturantname,
      size: size,
      time: time,
      addsomthing: addsomthing,
      occasion: occasion,
      phone: userModel!.phone,
      table1: false,
      table2: false,
      table3: false,
      table4: false,
      table5: false,
      table6: false,
      table7: false,
      table8: false,
      colorTable1: false,
      colorTable2: false,
      colorTable3: false,
      colorTable4: false,
      colorTable5: false,
      colorTable6: false,
      colorTable7: false,
      colorTable8: false,
      resturantImage: resturantImage,
    );

    await FirebaseFirestore.instance
        .collection("Admin")
        .doc(adminId)
        .collection('Reservation')
        .add(model.toMap())
        .then((value) async {
      reserveUid = value.id;
      await FirebaseFirestore.instance
          .collection("Admin")
          .doc(adminId)
          .collection('Reservation')
          .doc(reserveUid)
          .update({"reservationUid": reserveUid});
      adminUid = adminId;
      time = time;
      emit(MakeReservationSuccessState());
    }).catchError((error) {
      emit(MakeReservationErrorState());
      print(error);
    });
  }

  // Reservation-----------------------------------------------------------------------------
  // getInvoiceData----------------------------------------------------------------------
  void getInvoiceData(String adminUid, String reserveUid) async {
    emit(GetInvoiceLoadingState());
    FirebaseFirestore.instance
        .collection("Admin")
        .doc(adminUid)
        .collection('Reservation')
        .doc(reserveUid)
        .get()
        .then((value) {
      print(value.data());
      resrvationModel = ResrvationModel.fromJson(value.data());
      print(resrvationModel);
      emit(GetInvoiceSuccessState());
    }).catchError((error) {
      emit(GetInvoiceErrorState(error));
    });
  }

  // favorites------------------------------------------------------------------------------
  List<FavoriteUserModel> favorites = [];

  void favorite({
    required String? name,
    required String? cover,
  }) async {


    emit(FavoriteLoadingState());

    try {
      // Check if the item already exists in the local favorites list
      bool exists = favorites
          .any((element) => element.name == name && element.cover == cover);

      if (!exists) {
        // Item does not exist, add it to Firestore and local list

        FavoriteUserModel model =
            FavoriteUserModel(name: name, cover: cover, isFavorite: true);
        await FirebaseFirestore.instance
            .collection('customers')
            .doc(cuId)
            .collection('favorite')
            .add(model.toMap());

        // Add to local favorites list
        favorites.add(model);

        emit(FavoriteSuccessState());
      } else {
        // Item already exists in the local favorites list
        emit(FavoriteErrorState("Item already in favorites"));
      }
    } catch (error) {
      emit(FavoriteErrorState(error.toString()));
    }
  }

  Future<void> removeFromFavorites() async {
    emit(FavoriteLoadingState());

    try {
      // Remove the item from Firestore
      await FirebaseFirestore.instance
          .collection('customers')
          .doc(cuId)
          .collection('favorite')
          .doc(favoriteId)
          .delete();

      // Remove the item from the local favorites list
      // favorites.removeWhere((element) => element.id == modelToRemove.id);

      // Update the isFavorite property of the removed item
      // modelToRemove.isFavorite = false;

      emit(FavoriteSuccessState());
    } catch (error) {
      emit(FavoriteErrorState(error.toString()));
    }
  }

  void getFavoriteData() {
    FirebaseFirestore.instance
        .collection('customers')
        .doc(cuId)
        .collection('favorite')
        .snapshots()
        .listen((querySnapshot) {
      favorites = []; // Clear the list to avoid duplicates
      querySnapshot.docs.forEach((element) {
        favoriteId = element.id;
        favorites.add(FavoriteUserModel.fromJson(element.data()));
      });
      emit(GetFavoriteSuccessState());
    }, onError: (error) {
      emit(GetFavoriteErrorState(error.toString()));
      print(error);
    });
  }
}
