import 'package:dio/dio.dart';
import 'package:retrofit/http.dart';

import '../models/genre_response.dart';
import '../models/movie_respose.dart';

part 'tmdb_service.g.dart';

@RestApi()
abstract class TmdbService {
  factory TmdbService(Dio dio, {String baseUrl}) = _TmdbService;

  @GET('/genre/movie/list')
  Future<GenreResponse> getGenres({
    @Query('language') String language = 'pt-BR',
  });

  @GET('/movie/popular')
  Future<MovieRespose> getPopularMovies({
    @Query('language') String language = 'pt-BR',
    @Query('page') int page = 1,
  });

  @GET('/movie/top_rated')
  Future<MovieRespose> getTopRagedMovies({
    @Query('language') String language = 'pt-BR',
    @Query('page') int page = 1,
  });

  @GET('/movie/now_playing')
  Future<MovieRespose> getNowPlaying({
    @Query('language') String language = 'pt-BR',
    @Query('page') int page = 1,
  });

  @GET('/movie/upcoming')
  Future<MovieRespose> getUpComing({
    @Query('language') String language = 'pt-BR',
    @Query('page') int page = 1,
  });
}
