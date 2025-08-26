import 'package:bloc/bloc.dart';
import 'package:docdoc_app/Feature/category/data/repo/home_repo_category_imple.dart';
import 'package:docdoc_app/Feature/home/data/model/specializat_data.dart';
import 'package:meta/meta.dart';

part 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit(this.homeRepoCategoryImple) : super(CategoryInitial());
  final HomeRepoCategoryImple homeRepoCategoryImple;


  Future<void> getAllCategory() async {
    emit(GetAllCategoryIsLoading());

    var result = await homeRepoCategoryImple.getAllCategory();

    result.fold(
      (l) => emit(GetAllCategoryIsFailure(errorMessage: l.message)),
      (r) => emit(GetAllCategoryIsSuccess(specializatList: r)),
    );
  }



}
