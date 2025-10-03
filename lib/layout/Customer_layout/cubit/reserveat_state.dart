abstract class ReserveStates {}

class ReserveInitialState extends ReserveStates {}

class ReserveGetUserLoadingState extends ReserveStates {}

class ReserveGetUserSuccessState extends ReserveStates {}

class ReserveGetUserErrorState extends ReserveStates {
  final String error;

  ReserveGetUserErrorState(this.error);
}

class UserProfileImagePickedSuccessState extends ReserveStates {}

class UserProfileImagePickedErrorState extends ReserveStates {}

class UserUploadProfileImageSuccessState extends ReserveStates {}

class UserUploadProfileImageErrorState extends ReserveStates {}

class UserUpdateLoadingState extends ReserveStates {}

class UserUpdateErrorState extends ReserveStates {}

class ReserveGetCtegorySuccessState extends ReserveStates {}

class ReserveGetCtegoryErrorState extends ReserveStates {
  final String error;

  ReserveGetCtegoryErrorState(this.error);
}

class ReserveChangeNavbarState extends ReserveStates {}

class SettingsState extends ReserveStates {}

class ReserveGetAdminDataSuccessState extends ReserveStates {}

class ReserveGetAdminDataErrorState extends ReserveStates {
  final String error;

  ReserveGetAdminDataErrorState(this.error);
}

class ReserveCreateCommentLodaingState extends ReserveStates {}

class ReserveCreateCommentSuccessState extends ReserveStates {}

class ReserveCreateCommentErrorState extends ReserveStates {}

class ReserveGetCommentLodingState extends ReserveStates {}

class ReserveGetCommentSuccessState extends ReserveStates {}

class ReserveGetCommentErrorState extends ReserveStates {}

class ReserveChangeDropDownState extends ReserveStates {}

class ReserveChangeDropDownSpecialState extends ReserveStates {}

class LoadingDateState extends ReserveStates {}

class SuccessGraduationDateState extends ReserveStates {
  String date;

  SuccessGraduationDateState(this.date);
}

class DateNotSlectedState extends ReserveStates {
  String text;

  DateNotSlectedState(this.text);
}

// makeRservation-------------------------------------------------------

class MakeReservationSuccessState extends ReserveStates {}

class MakeReservationErrorState extends ReserveStates {}

class UpdateReservationLoadingState extends ReserveStates {}

class UpdateReservationSuccessState extends ReserveStates {}

class UpdateReservationErrorState extends ReserveStates {
  final error;

  UpdateReservationErrorState(this.error);
}

class ColorReservationLoadingState extends ReserveStates {}

class ColorReservationSuccessState extends ReserveStates {}

class ColorReservationErrorState extends ReserveStates {}

class Update2ReservationLoadingState extends ReserveStates {}

class Update2ReservationSuccessState extends ReserveStates {}

class Update2ReservationErrorState extends ReserveStates {
  final error;

  Update2ReservationErrorState(this.error);
}

class GetInvoiceLoadingState extends ReserveStates {}

class GetInvoiceSuccessState extends ReserveStates {}

class GetInvoiceErrorState extends ReserveStates {
  final error;

  GetInvoiceErrorState(this.error);
}

class FavoriteLoadingState extends ReserveStates {}

class FavoriteSuccessState extends ReserveStates {}

class FavoriteErrorState extends ReserveStates {
  final error;

  FavoriteErrorState(this.error);
}

class GetFavoriteSuccessState extends ReserveStates {}

class GetFavoriteErrorState extends ReserveStates {
  final error;

  GetFavoriteErrorState(this.error);
}

class GetUserReserSuccessState extends ReserveStates {}

class GetUserReserLoadingState extends ReserveStates {}

class GetUserReserErrortate extends ReserveStates {
  final error;

  GetUserReserErrortate(this.error);
}
