part of 'search_bloc.dart';

@immutable
abstract class SearchState {}

class SearchInitial extends SearchState {}

class SearchIsLoading extends SearchState {}

class SearchIsFailure extends SearchState {
  final String errorMessage;

  SearchIsFailure({required this.errorMessage});
}

class SearchIsSuccess extends SearchState {
  final List<Doctor> allDoctor;

  SearchIsSuccess({required this.allDoctor});
}
