import 'package:spahomework/features/movies/domain/entity/movie_entity.dart';

class MovieModel extends MovieEntity {
  MovieModel({
    required super.id,
    required super.title,  
    required super.year, 
    required super.description,
  });
}