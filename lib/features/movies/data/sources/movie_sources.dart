import 'package:spahomework/features/movies/data/models/movie_model.dart';

abstract interface class MovieLocalSource {
  Future<List> getMovies();
  Future<void> addMovie(MovieModel movie);
  Future<void> deleteMovie(int id);
  Future<void> editMovie(MovieModel movie);
}

class MovieLocalSourceImpl implements MovieLocalSource {
  final List<MovieModel> _storage = [];

  @override
  Future<List> getMovies() async {
    return _storage;
  }

  @override
  Future<void> addMovie(MovieModel movie)  async{
    _storage.add(movie);
  }

  @override
  Future<void> deleteMovie(int id)async {
    _storage.removeWhere((movie) => movie.id == id);
  }

  @override
  Future<void> editMovie(MovieModel movie)async {
    final index = _storage.indexWhere((m) => m.id == movie.id);
    if (index != -1) _storage[index] = movie;
  }
}