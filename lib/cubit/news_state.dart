import '../models/news_model.dart';

/// Abstract blueprint for global structural mutation events within the news module.
abstract class NewsState {}

class NewsInitial extends NewsState {}

class NewsLoading extends NewsState {}

class NewsLoaded extends NewsState {
  final List<NewsModel> articles;
  NewsLoaded(this.articles);
}

class NewsError extends NewsState {
  final String errorMessage;
  NewsError(this.errorMessage);
}