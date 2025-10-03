abstract class AdminLoginState {}

class AdminLoginInitialState extends AdminLoginState {}

class AdminLoginLoadingState extends AdminLoginState {}

class AdminLoginSuccessState extends AdminLoginState {
  final String uId;

  AdminLoginSuccessState(this.uId);
}

class AdminLoginErrorState extends AdminLoginState {
  final String error;

  AdminLoginErrorState(this.error);
}
class ShowPassLoginStates extends AdminLoginState {}

