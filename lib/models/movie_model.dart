import 'dart:ffi';

class Movie {
  final int id;
  final String title;
  final String description;
  final String poster_url;
  final String rating;
  final int duration;
  final String genre;
  final String release_date;
  final String created_at;
  final String updated_at;

  Movie({
    required this.id,
    required this.title,
    required this.description,
    required this.poster_url,
    required this.rating,
    required this.duration,
    required this.genre,
    required this.release_date,
    required this.created_at,
    required this.updated_at,
  });

  factory Movie.fromJson(Map json) {
    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      poster_url: json['poster_url'] ?? '',
      rating: json['rating'] ?? 0.0,
      duration: json['duration'] ?? 0,
      genre: json['genre'] ?? '',
      release_date: json['release_date'] ?? '',
      created_at: json['created_at'] ?? '',
      updated_at: json['updated_at'] ?? '',
    );
  }

  Map toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'poster_url': poster_url,
      'rating': rating,
      'duration': duration,
      'genre': genre,
      'release_date': release_date,
      'created_at': created_at,
      'updated_at': updated_at,
    };
  }
}
