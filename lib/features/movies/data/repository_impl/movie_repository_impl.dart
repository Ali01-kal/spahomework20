import 'package:spahomework/features/movies/data/models/movie_model.dart';
import 'package:spahomework/features/movies/data/sources/movie_sources.dart';
import 'package:spahomework/features/movies/domain/entity/movie_entity.dart';
import 'package:spahomework/features/movies/domain/repository/movie_repository.dart';

class MovieRepositoryImpl implements MovieRepository{
  final MovieLocalSource _localSource;
  MovieRepositoryImpl(this._localSource);

  @override
  Future<List<MovieEntity>> getMovies() async{
    final models = await _localSource.getMovies();
    return models.map((e) => MovieEntity(id: e.id, title: e.title, year: e.year, description: e.description)).toList();
  }

  @override
  Future<void> addMovie(MovieEntity movie)async {
    await _localSource.addMovie(MovieModel(id: movie.id, title: movie.title, year: movie.year, description: movie.description));
  }

  @override
  Future<void> deleteMovie(int id)async {
    await _localSource.deleteMovie(id);
  }

  @override
  Future<void> editMovie(MovieEntity movie) async{
    await _localSource.editMovie(MovieModel(id: movie.id, title: movie.title, year: movie.year, description: movie.description));
  }
}