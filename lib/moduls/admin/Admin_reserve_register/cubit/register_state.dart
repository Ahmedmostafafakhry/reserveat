abstract class AdminRgisterState {}

class AdminRgisterInitialState extends AdminRgisterState {}

class AdminRgisterLoadingState extends AdminRgisterState {}

class AdminRgisterSuccessState extends AdminRgisterState {}

class AdminRgisterErrorState extends AdminRgisterState {
  final String error;

  AdminRgisterErrorState(this.error);
}

class AdminCreateUserSuccessState extends AdminRgisterState {}

class AdminCreateUserErrorState extends AdminRgisterState {
  final String error;

  AdminCreateUserErrorState(this.error);
}

class AdminImagesPickedLoadingState extends AdminRgisterState {}

class AdminCoverPickedLoadingState extends AdminRgisterState {}

class AdminImagesPickedSuccessState extends AdminRgisterState {}

class AdminImagesDeleteLoadingState extends AdminRgisterState {}

class AdminImagesDeleteSuccessState extends AdminRgisterState {}

class AdminUserRgisterLoadingState extends AdminRgisterState {}

class SocialUploadProfileImageSuccessState extends AdminRgisterState {}

class SocialUploadProfileImageErrorState extends AdminRgisterState {}

class SocialUploadCoverImageSuccessState extends AdminRgisterState {}

class SocialUploadCoverImageErrorState extends AdminRgisterState {}

class ShowPassLoginStates extends AdminRgisterState {}
