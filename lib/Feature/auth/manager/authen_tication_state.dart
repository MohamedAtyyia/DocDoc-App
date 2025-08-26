part of 'authen_tication_cubit.dart';

@immutable
abstract class AuthenTicationState {}

class AuthenTicationInitial extends AuthenTicationState {}


class AuthenTicationIsLoading extends AuthenTicationState {}


class AuthenTicationIsSuccess extends AuthenTicationState {
  final AuthModel authModel;

  AuthenTicationIsSuccess({required this.authModel}); 
}

class AuthenTicationIsFaiulre extends AuthenTicationState {
  final Failure failure;

  AuthenTicationIsFaiulre({required this.failure});
}
