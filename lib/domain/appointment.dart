import 'package:uuid/uuid.dart';

var uuid = Uuid();

enum Status { Booked, Completed, Cancelled }

class Appointment {
  final String _id;
  DateTime _time;
  final String _doctorId;
  final String _patientId;
  String _reason;
  Status _status;
  String? _prescription;
  Appointment({
    String? appointmentId,
    required DateTime time,
    required String doctorId,
    required String patientId,
    required String reason,
    Status status = Status.Booked,
    String? prescription,
  })  : _id = appointmentId ?? Uuid().v4(),
        _time = time,
        _doctorId = doctorId,
        _patientId = patientId,
        _status = status,
        _reason = reason,
        _prescription = prescription ?? "none";

  String get id => _id;
  DateTime get time => _time;
  String get doctorId => _doctorId;
  String get patientId => _patientId;
  String get reason => _reason;
  Status get status => _status;
  String? get prescription => _prescription;

  set schedule(DateTime newTime) => _time = newTime;
  set reasonUpdate(String newReason) => _reason = newReason;
  set prescriptionUpdate(String newPrescription) =>
      _prescription = newPrescription;
  set statusUpdate(Status newStatus) => _status = newStatus;

  Map<String, dynamic> toJson() => {
        'id': _id,
        'time': _time.toIso8601String(),
        'doctorId': _doctorId,
        'patientId': _patientId,
        'reason': _reason,
        'status': _status.toString().split('.').last,
        'prescription': _prescription,
      };

  factory Appointment.fromJson(Map<String, dynamic> json) => Appointment(
        appointmentId: json['id'],
        time: DateTime.parse(json['time']),
        doctorId: json['doctorId'],
        patientId: json['patientId'],
        reason: json['reason'],
        status: Status.values
            .firstWhere((s) => s.toString().split('.').last == json['status']),
        prescription: json['prescription'],
      );
}
