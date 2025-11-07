import 'package:uuid/uuid.dart';
import './person.dart';

var uuid = Uuid();

class Doctor extends Person {
  final String _specialization;
  List<DateTime> _occupiedTime;

  Doctor({
    super.personId,
    required super.fullName,
    required super.gender,
    required super.age,
    required super.phoneNum,
    required super.birthDate,
    required String specialization,
    List<DateTime>? occupiedTime,
  })  : _specialization = specialization,
        _occupiedTime = occupiedTime ?? [];

  String get specialization => _specialization;
  List<DateTime> get occupiedTime => _occupiedTime;

  set occupiedTimeUpdate(List<DateTime> newOccupiedTime) =>
      _occupiedTime = newOccupiedTime;

  bool checkAvailablity(DateTime dateTime) {
    for (var time in _occupiedTime) {
      final start = time;
      final end = time.add(Duration(minutes: 59));
      if (!dateTime.isAfter(start) && !dateTime.isBefore(end)) {
        return false;
      }
    }
    return true;
  }

  @override
  Map<String, dynamic> toJson() => {
        ...super.toJson(),
        'specialization': specialization,
        'occupiedTime': occupiedTime.map((d) => d.toIso8601String()).toList(),
      };

  factory Doctor.fromJson(Map<String, dynamic> json) => Doctor(
        personId: json['id'],
        fullName: json['fullName'],
        gender: json['gender'],
        age: json['age'],
        phoneNum: json['phoneNum'],
        birthDate: DateTime.parse(json['birthDate']),
        specialization: json['specialization'],
        occupiedTime: (json['occupiedTime'] as List)
            .map((t) => DateTime.parse(t))
            .toList(),
      );
}
