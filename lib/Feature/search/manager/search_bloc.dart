import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:docdoc_app/Feature/home/data/model/doctor_mdoel.dart';
import 'package:docdoc_app/Feature/search/data/repo/home_repo_search_imple.dart';
import 'package:meta/meta.dart';
import 'package:stream_transform/stream_transform.dart';

part 'search_event.dart';
part 'search_state.dart';



class SearchBloc extends Bloc<SearchEvent, SearchState> {
  static const _debounceDuration = Duration(milliseconds: 400);

  static EventTransformer<E> debounceRestartable<E>(Duration duration) {
    return (events, mapper) {
      return restartable<E>().call(events.debounce(duration), mapper);
    };
  }

  final HomeRepoSearchImple homeRepoSearchImple;

  List<Doctor> _lastResults = [];
  String _lastQuery = "";

  SearchBloc(this.homeRepoSearchImple) : super(SearchInitial()) {
    on<SearchTextChanged>(
      (event, emit) async {
        final newQuery = event.query.trim();

        if (newQuery.isEmpty) {
          _lastResults = [];
          emit(SearchInitial());
          _lastQuery = newQuery;
          return;
        }

        if (newQuery.length < _lastQuery.length) {
          if (_lastResults.isNotEmpty) {
            emit(SearchIsSuccess(allDoctor: _lastResults));
          } else {
            emit(SearchInitial());
          }
          _lastQuery = newQuery;
          return;
        }

        emit(SearchIsLoading());

        final results = await homeRepoSearchImple.searchOfDoctor(
          title: newQuery,
        );

        results.fold(
          (l) => emit(SearchIsFailure(errorMessage: l.message)),
          (r) {
            if (r.isNotEmpty) {
              _lastResults = r;
            }
            emit(SearchIsSuccess(allDoctor: r));
          },
        );

        _lastQuery = newQuery;
      },
      transformer: debounceRestartable(_debounceDuration),
    );
  }
}
