import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/news_service.dart';
import 'news_state.dart';

/// Controller engine handling asynchronous states to pipe data straight into the viewport.
class NewsCubit extends Cubit<NewsState> {
  final NewsService service;

  NewsCubit(this.service) : super(NewsInitial());

  /// Coordinates pipeline workflows to pull data and broadcast status updates.
  Future<void> loadSportsNews() async {
    try {
      emit(NewsLoading());
      final articles = await service.fetchSportsNews();
      emit(NewsLoaded(articles));
    } catch (e) {
      emit(NewsError(e.toString()));
    }
  }
}