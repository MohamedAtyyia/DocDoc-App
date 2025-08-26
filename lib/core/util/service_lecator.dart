import 'package:dio/dio.dart';
import 'package:docdoc_app/Feature/auth/data/repo/home_repo_auth_imple.dart';
import 'package:docdoc_app/Feature/booking/data/repo/home_repo_booking_imple.dart';
import 'package:docdoc_app/Feature/category/data/repo/home_repo_category_imple.dart';
import 'package:docdoc_app/Feature/home/data/repo/home_repo_home_imple.dart';
import 'package:docdoc_app/Feature/my_appointment/data/repo/home_repo_all_booking_imple.dart';
import 'package:docdoc_app/Feature/profile/data/repo/home_repo_imple_get_user.dart';
import 'package:docdoc_app/Feature/search/data/repo/home_repo_search_imple.dart';
import 'package:docdoc_app/core/data/remot_data/api_const.dart';
import 'package:docdoc_app/core/data/remot_data/api_service.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

final getIt = GetIt.instance;

void setup() {
getIt.registerLazySingleton<Dio>(() => createDioClient());
getIt.registerLazySingleton<ApiService>(() => ApiService(dio: getIt.get<Dio>()));
getIt.registerLazySingleton<HomeRepoAuthImple>(() => HomeRepoAuthImple(apiService: getIt.get<ApiService>()));
getIt.registerLazySingleton<HomeRepoHomeImple>(() => HomeRepoHomeImple(apiService: getIt.get<ApiService>()));
getIt.registerLazySingleton<HomeRepoBookingImple>(() => HomeRepoBookingImple(apiService: getIt.get<ApiService>()));
getIt.registerLazySingleton<HomeRepoGetAllBookingImple>(() => HomeRepoGetAllBookingImple(apiService: getIt.get<ApiService>()));
getIt.registerLazySingleton<HomeRepoImpleGetUser>(() => HomeRepoImpleGetUser(apiService: getIt.get<ApiService>()));
getIt.registerLazySingleton<HomeRepoSearchImple>(() => HomeRepoSearchImple(apiService: getIt.get<ApiService>()));
getIt.registerLazySingleton<HomeRepoCategoryImple>(() => HomeRepoCategoryImple(apiService: getIt.get<ApiService>()));

  // Alternatively you could write it if you don't like global variables
  // GetIt.I.registerSingleton<AppModel>(AppModel());
}



Dio createDioClient() {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConst.baseUrl,
      sendTimeout: const Duration(seconds: 20),
      receiveDataWhenStatusError: true,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );

  // Add interceptors
  dio.interceptors.addAll([
    PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      error: true,
      compact: true,
      maxWidth: 90,
    ),
    // ممكن تضيف Interceptor خاص بيك للتوكن
  ]);

  return dio;
}
