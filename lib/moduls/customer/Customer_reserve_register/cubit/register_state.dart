abstract class reserveRgisterState {}

class reserveRgisterInitialState extends reserveRgisterState {}

class reserveRgisterLoadingState extends reserveRgisterState {}

class reserveRgisterSuccessState extends reserveRgisterState {}

class reserveRgisterErrorState extends reserveRgisterState {
  final String error;

  reserveRgisterErrorState(this.error);
}

class reserveCreateUserSuccessState extends reserveRgisterState {}

class reserveCreateUserErrorState extends reserveRgisterState {
  final String error;

  reserveCreateUserErrorState(this.error);
}
class ShowPassLoginStates extends reserveRgisterState {}