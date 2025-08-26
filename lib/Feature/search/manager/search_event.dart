part of 'search_bloc.dart';

@immutable
abstract class SearchEvent {}

class SearchTextChanged extends SearchEvent {
  final String query;

  SearchTextChanged({required this.query});
}
