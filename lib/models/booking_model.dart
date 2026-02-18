class BookingModel {
  final int id;
  final String bookingId;
  final int userId;
  final int movieId;
  final DateTime bookingDate;
  final int seatsBooked;
  final List<String> seatNumbers;
  final double totalAmount;
  final String bookingStatus;
  final DateTime createdAt;
  final int hallId;
  final int slotTimeId;
  final DateTime updatedAt;

  BookingModel({
    required this.id,
    required this.bookingId,
    required this.userId,
    required this.movieId,
    required this.bookingDate,
    required this.seatsBooked,
    required this.seatNumbers,
    required this.totalAmount,
    required this.bookingStatus,
    required this.createdAt,
    required this.hallId,
    required this.slotTimeId,
    required this.updatedAt,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'],
      bookingId: json['booking_id'],
      userId: json['user_id'],
      movieId: json['movie_id'],
      bookingDate: DateTime.parse(json['booking_date']),
      seatsBooked: json['seats_booked'],
      seatNumbers: json['seat_numbers'].toString().split(
        ',',
      ), // Convert "F1,F2" -> ["F1","F2"]
      totalAmount: double.parse(json['total_amount'].toString()),
      bookingStatus: json['booking_status'],
      createdAt: DateTime.parse(json['created_at']),
      hallId: json['hall_id'],
      slotTimeId: json['slot_time_id'],
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "booking_id": bookingId,
      "user_id": userId,
      "movie_id": movieId,
      "booking_date": bookingDate.toIso8601String(),
      "seats_booked": seatsBooked,
      "seat_numbers": seatNumbers.join(','),
      "total_amount": totalAmount.toStringAsFixed(2),
      "booking_status": bookingStatus,
      "created_at": createdAt.toIso8601String(),
      "hall_id": hallId,
      "slot_time_id": slotTimeId,
      "updated_at": updatedAt.toIso8601String(),
    };
  }
}

// booking_id: bookingId,
//         movie_title: movie.title,
//         booking_date,
//         booking_time: slotTime.time,
//         slot_label: slotTime.label,
//         seats_booked,
//         seat_numbers,
//         total_amount,
//         booking_status: 'pending',

class ConfirmedBookingModel {
  String booking_id;
  String movie_title;
  String booking_date;
  int seats_booked;
  String seat_numbers;
  double total_amount;
  String booking_status;

  ConfirmedBookingModel({
    required this.booking_id,
    required this.movie_title,
    required this.booking_date,
    required this.seats_booked,
    required this.seat_numbers,
    required this.total_amount,
    required this.booking_status,
  });

  factory ConfirmedBookingModel.fromJson(Map<String, dynamic> json) {
    return ConfirmedBookingModel(
      booking_id: json['booking_id'],
      movie_title: json['movie_title'],
      booking_date: json['booking_date'],
      seats_booked: json['seats_booked'],
      seat_numbers: json['seat_numbers'],
      total_amount: double.parse(json['total_amount'].toString()),
      booking_status: json['booking_status'],
    );
  }
}
