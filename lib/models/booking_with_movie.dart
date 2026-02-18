class BookingWithMovie {
  final String bookingId;
  final DateTime bookingDate;
  final int slotTimeId;
  final int seatsBooked;
  final String seatNumbers;
  final String totalAmount;
  final String bookingStatus;
  final int movieId;
  final String movieTitle;
  final String posterUrl;
  final String genre;
  final int duration;
  final String rating;

  BookingWithMovie({
    required this.bookingId,
    required this.bookingDate,
    required this.slotTimeId,
    required this.seatsBooked,
    required this.seatNumbers,
    required this.totalAmount,
    required this.bookingStatus,
    required this.movieId,
    required this.movieTitle,
    required this.posterUrl,
    required this.genre,
    required this.duration,
    required this.rating,
  });

  factory BookingWithMovie.fromJson(Map<String, dynamic> json) {
    return BookingWithMovie(
      bookingId: json['booking_id'],
      bookingDate: DateTime.parse(json['booking_date']),
      slotTimeId: json['slot_time_id'],
      seatsBooked: json['seats_booked'],
      seatNumbers: json['seat_numbers'],
      totalAmount: json['total_amount'],
      bookingStatus: json['booking_status'],
      movieId: json['movie_id'],
      movieTitle: json['movie_title'],
      posterUrl: json['poster_url'],
      genre: json['genre'],
      duration: json['duration'],
      rating: json['rating'],
    );
  }
}
