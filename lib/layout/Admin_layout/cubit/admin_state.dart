abstract class AdminStates {}

class AdminInitialState extends AdminStates {}

class AdminChangeNavbarState extends AdminStates {}

class ReserveGetAdminLoadingState extends AdminStates {}

class ReserveGetAdminSuccessState extends AdminStates {}

class ReserveGetAdminErrorState extends AdminStates {
  final String error;

  ReserveGetAdminErrorState(this.error);
}

class ReserveGetReservationsLoadingState extends AdminStates {}

class ReserveGetReservationsSuccessState extends AdminStates {}

class ReserveGetReservationsErrorState extends AdminStates {
  final String error;

  ReserveGetReservationsErrorState(this.error);
}

class ReserveGetCommentsLoadingState extends AdminStates {}

class ReserveGetCommentsSuccessState extends AdminStates {}

class ReserveGetCommentsErrorState extends AdminStates {
  final String error;

  ReserveGetCommentsErrorState(this.error);
}

class AdminUserErrorState extends AdminStates {}

class AdminImagesPickedUpdateLoadingState extends AdminStates {}

class AdminImagesDeleteUpdateLoadingState extends AdminStates {}

class AdminImagesUpdateLoadingState extends AdminStates {}

class AdminImageUpdateErrorState extends AdminStates {}
class AdminDeleteState extends AdminStates {}
class AdminDeleteErrorState extends AdminStates {}
