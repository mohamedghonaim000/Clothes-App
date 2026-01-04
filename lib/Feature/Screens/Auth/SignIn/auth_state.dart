part of 'auth_cubit.dart';

sealed class AuthState {}

final class AuthInitial extends AuthState {}
class LoginLoading extends AuthState{}
class LoginSuccess extends AuthState{}
class LoginFailure extends AuthState{
  final String errMsg;
   LoginFailure(this.errMsg);

  // Sign up states


}
class signUpLoading extends AuthState{}
class signUpSuccess extends AuthState{}
class signUpFailure extends AuthState{
  final String errMsg;
  signUpFailure(this.errMsg);
}


