import 'dart:convert';
import 'dart:io';
import '../domain/appointment.dart';
import '../domain/patient.dart';
import '../domain/doctor.dart';

class HospitalRepository {
  final String appointmentFile;
  final String patientFile;
  final String doctorFile;

  HospitalRepository({
    required this.appointmentFile,
    required this.patientFile,
    required this.doctorFile,
  });

  List<Appointment> loadAppointments() {
    final file = File(appointmentFile);
    if (!file.existsSync()) return [];

    try {
      final data = jsonDecode(file.readAsStringSync()) as List;
      return data.map((a) => Appointment.fromJson(a)).toList();
    } catch (e) {
      throw Exception("Error loading appointments: $e");
    }
  }

  void saveAppointments(List<Appointment> appointments) {
    final file = File(appointmentFile);
    try {
      final jsonData = appointments.map((a) => a.toJson()).toList();
      file.writeAsStringSync(jsonEncode(jsonData), flush: true);
      print("Appointments saved.");
    } catch (e) {
      throw Exception("Error saving appointments: $e");
    }
  }

  List<Patient> loadPatients() {
    final file = File(patientFile);
    if (!file.existsSync()) return [];

    try {
      final data = jsonDecode(file.readAsStringSync()) as List;
      return data.map((p) => Patient.fromJson(p)).toList();
    } catch (e) {
      throw Exception("Error loading patients: $e");
    }
  }

  void savePatients(List<Patient> patients) {
    final file = File(patientFile);
    try {
      final jsonData = patients.map((p) => p.toJson()).toList();
      file.writeAsStringSync(jsonEncode(jsonData), flush: true);
      print("Patients saved.");
    } catch (e) {
      throw Exception("Error saving patients: $e");
    }
  }

  List<Doctor> loadDoctors() {
    final file = File(doctorFile);
    if (!file.existsSync()) return [];

    try {
      final data = jsonDecode(file.readAsStringSync()) as List;
      return data.map((d) => Doctor.fromJson(d)).toList();
    } catch (e) {
      throw Exception("Error loading doctors: $e");
    }
  }

  void saveDoctors(List<Doctor> doctors) {
    final file = File(doctorFile);
    try {
      final jsonData = doctors.map((d) => d.toJson()).toList();
      file.writeAsStringSync(jsonEncode(jsonData), flush: true);
      print("Doctors saved.");
    } catch (e) {
      throw Exception("Error saving doctors: $e");
    }
  }
}
