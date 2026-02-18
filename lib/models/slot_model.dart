class SlotModel {
  String? slot_date;
  int? hall_id;
  String? hall_name;
  int? screens_available;
  List<Showtime>? showtimes;

  SlotModel({
    this.slot_date,
    this.hall_id,
    this.hall_name,
    this.screens_available,
    this.showtimes,
  });

  factory SlotModel.fromJson(Map<String, dynamic> json) => SlotModel(
    slot_date: json['slot_date'] as String?,
    hall_id: json['hall_id'] as int?,
    hall_name: json['hall_name'] as String?,
    screens_available: json['screens_available'] as int?,
    showtimes: (json['showtimes'] as List?)
        ?.map((dynamic e) => Showtime.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

class Showtime {
  String? label;
  String? hour;

  Showtime({this.label, this.hour});

  factory Showtime.fromJson(Map<String, dynamic> json) =>
      Showtime(label: json['label'] as String?, hour: json['hour'] as String?);
}
