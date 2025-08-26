part of 'user_cubit.dart';

@immutable
abstract class UserState {}

class UserInitial extends UserState {}

class GetUserIsLoading extends UserState {}

class GetUserIsSuccess extends UserState {}

class GetUserIsFailure extends UserState {
  final String message;

  GetUserIsFailure({required this.message});
}



class UpdateUserIsLoading extends UserState {}

class UpdateUserIsFailure extends UserState {
  final String message;

  UpdateUserIsFailure({required this.message});
}

class UpdateUserIsSuccess extends UserState {}


class LogoutIsLoading extends UserState {}

class LogoutIsFailure extends UserState {
  final String errorMessage;

  LogoutIsFailure({required this.errorMessage});
}

class LogoutIsSuccess extends UserState {}
