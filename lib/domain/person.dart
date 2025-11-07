import 'package:uuid/uuid.dart';

var uuid = Uuid();

class Person {
  final String _id;
  String _fullName;
  final String _gender;
  int _age;
  final DateTime _birthDate;
  String _phoneNum;

  Person({
    String? personId,
    required String fullName,
    required String gender,
    required int age,
    required DateTime birthDate,
    required String phoneNum,
  })  : _id = personId ?? Uuid().v4(),
        _fullName = fullName,
        _gender = gender,
        _age = age,
        _birthDate = birthDate,
        _phoneNum = phoneNum;

  String get id => _id;
  String get fullName => _fullName;
  String get gender => _gender;
  int get age => _age;
  DateTime get birthDate => _birthDate;
  String get phoneNum => _phoneNum;

  set fullNameUpdate(String newFullName) => _fullName = newFullName;
  set ageUpdate(int newAge) => _age = newAge;
  set phoneNumUpdate(String newPhoneNum) => _phoneNum = newPhoneNum;

  Map<String, dynamic> toJson() => {
        'id': _id,
        'fullName': _fullName,
        'gender': _gender,
        'age': _age,
        'birthDate': _birthDate.toIso8601String(),
        'phoneNum': _phoneNum,
      };
}
