import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forms_validation/features/auth/presentation/controller/login_states.dart';

class LoginCubit extends Cubit<LoginStates> {
  LoginCubit() : super(LoginCubitInitial());

  bool isPasswordObsecure = true;

  void togglePasswordVisibility() {
    isPasswordObsecure = !isPasswordObsecure;
    emit(TogglePasswordVisibilityState());
  }
}
