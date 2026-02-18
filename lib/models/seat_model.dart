enum SeatType { vip, premium, regular }

class Seat {
  final String id;
  final SeatType type;
  bool isSelected;
  bool isBooked;

  Seat({
    required this.id,
    required this.type,
    this.isSelected = false,
    this.isBooked = false,
  });
}
