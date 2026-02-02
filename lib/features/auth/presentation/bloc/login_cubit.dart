import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/use_cases/login_user.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUser loginUser;

  LoginCubit(this.loginUser) : super(LoginInitial());

  void login(String email, String password) async {
    emit(LoginLoading());

    final result = await loginUser(LoginParams(email, password),);

    result.fold((failure) => emit(LoginError(failure.message)), (_) => emit(LoginSuccess()),);
  }
}
