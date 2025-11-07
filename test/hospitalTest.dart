import 'package:test/test.dart';
import '../lib/domain/hospital.dart';
import '../lib/domain/patient.dart';
import '../lib/domain/doctor.dart';
import '../lib/domain/appointment.dart';
import '../lib/data/hospitalRepository.dart';

// A mock HospitalRepository so we don’t touch real files
class MockHospitalRepository extends HospitalRepository {
  List<Patient> mockPatients = [];
  List<Doctor> mockDoctors = [];
  List<Appointment> mockAppointments = [];

  MockHospitalRepository()
      : super(
          appointmentFile: 'test_appointments.json',
          patientFile: 'test_patients.json',
          doctorFile: 'test_doctors.json',
        );

  @override
  List<Patient> loadPatients() => mockPatients;
  @override
  List<Doctor> loadDoctors() => mockDoctors;
  @override
  List<Appointment> loadAppointments() => mockAppointments;

  @override
  void savePatients(List<Patient> patients) => mockPatients = patients;
  @override
  void saveDoctors(List<Doctor> doctors) => mockDoctors = doctors;
  @override
  void saveAppointments(List<Appointment> appointments) =>
      mockAppointments = appointments;
}

void main() {
  group('Hospital Tests', () {
    late Hospital hospital;
    late MockHospitalRepository mockRepo;
    late Doctor doctor;
    late Patient patient;

    setUp(() {
      mockRepo = MockHospitalRepository();
      hospital = Hospital(name: "Test Hospital", hospitalFiles: mockRepo);

      doctor = Doctor(
        fullName: "Dr. John Doe",
        gender: "Male",
        age: 45,
        birthDate: DateTime(1980, 5, 5),
        phoneNum: "0123456789",
        specialization: "Cardiology",
      );

      patient = Patient(
        fullName: "Alice Smith",
        gender: "Female",
        age: 28,
        birthDate: DateTime(1997, 8, 20),
        phoneNum: "0987654321",
        illness: "None",
      );

      hospital.doctors.add(doctor);
      hospital.patients.add(patient);
    });

    test('Book appointment successfully', () {
      final schedule = DateTime(2025, 11, 10, 10, 0);
      hospital.bookedAppointment(patient, doctor, schedule, "Checkup");

      expect(hospital.appointments.length, 1);
      expect(hospital.appointments.first.reason, "Checkup");
      expect(hospital.appointments.first.status, Status.Booked);
    });

    test('Find doctor by name', () {
      final found = hospital.findDoctorByName("Dr. John Doe");
      expect(found.fullName, "Dr. John Doe");
    });

    test('Find patient by name', () {
      final found = hospital.findpatientByName("Alice Smith");
      expect(found.fullName, "Alice Smith");
    });

    test('Find doctor by specialization', () {
      final result = hospital.findDoctorBySpecialization("Cardiology");
      expect(result.length, 1);
      expect(result.first.specialization, "Cardiology");
    });

    test('Change appointment schedule', () {
      final schedule = DateTime(2025, 11, 10, 10, 0);
      hospital.bookedAppointment(patient, doctor, schedule, "Checkup");

      final appointment = hospital.appointments.first;
      final newTime = DateTime(2025, 11, 12, 15, 0);
      hospital.changeAppointmentSchedule(
          appointment, doctor, "Doctor not available", newTime);

      expect(appointment.time, newTime);
      expect(appointment.reason.contains("Doctor not available"), isTrue);
    });

    test('Cancel appointment', () {
      final schedule = DateTime(2025, 11, 10, 10, 0);
      hospital.bookedAppointment(patient, doctor, schedule, "Checkup");
      final appointment = hospital.appointments.first;

      hospital.cancelledAppointment(appointment);

      expect(appointment.status, Status.Cancelled);
    });

    test('Update after appointment', () {
      final schedule = DateTime(2025, 11, 10, 10, 0);
      hospital.bookedAppointment(patient, doctor, schedule, "Checkup");
      final appointment = hospital.appointments.first;

      hospital.updateAfterAppointment(
          "Flu", "Take medicine", doctor, patient, appointment);

      expect(appointment.status, Status.Completed);
      expect(appointment.prescription, "Take medicine");
      expect(patient.illness, "Flu");
    });
  });
}
