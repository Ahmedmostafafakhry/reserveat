abstract class ReserveLoginState {}

class ReserveLoginInitialState extends ReserveLoginState {}

class ReserveLoginLoadingState extends ReserveLoginState {}

class ReserveLoginSuccessState extends ReserveLoginState {
  final String uId;

  ReserveLoginSuccessState(this.uId);
}

class ReserveLoginErrorState extends ReserveLoginState {
  final String error;

  ReserveLoginErrorState(this.error);
}
class ShowPassLoginStates extends ReserveLoginState {}
