part of 'category_cubit.dart';

@immutable
abstract class CategoryState {}

class CategoryInitial extends CategoryState {}

class GetAllCategoryIsLoading extends CategoryState {}

class GetAllCategoryIsSuccess extends CategoryState {
  final List<SpecializationData> specializatList;

  GetAllCategoryIsSuccess({required this.specializatList});
}

class GetAllCategoryIsFailure extends CategoryState {
  final String errorMessage;

  GetAllCategoryIsFailure({required this.errorMessage});
}


