import 'package:uuid/uuid.dart';
import './person.dart';

var uuid = Uuid();

class Patient extends Person {
  String _illness;

  Patient(
      {super.personId,
      required super.fullName,
      required super.phoneNum,
      required super.age,
      required super.gender,
      required super.birthDate,
      String? illness})
      : _illness = illness ?? "Not yet test";

  String get illness => _illness;

  set illnessUpdate(String newIllness) => _illness = newIllness;

  @override
  Map<String, dynamic> toJson() => {
        ...super.toJson(),
        'illness': _illness,
      };
  factory Patient.fromJson(Map<String, dynamic> json) => Patient(
        personId: json['id'],
        fullName: json['fullName'],
        phoneNum: json['phoneNum'],
        age: json['age'],
        gender: json['gender'],
        birthDate: DateTime.parse(json['birthDate']),
        illness: json['illness'],
      );
}
