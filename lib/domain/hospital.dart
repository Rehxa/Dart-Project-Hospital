import 'package:uuid/uuid.dart';
import './patient.dart';
import './appointment.dart';
import './doctor.dart';
import '../data/hospitalRepository.dart';

var uuid = Uuid();

class Hospital {
  final String name;
  List<Appointment> _appointments;
  List<Patient> _patients;
  List<Doctor> _doctors;
  HospitalRepository _hospitalFiles;
  Hospital(
      {required this.name,
      required HospitalRepository hospitalFiles,
      List<Doctor>? doctors,
      List<Appointment>? appointments,
      List<Patient>? patients})
      : _hospitalFiles = hospitalFiles,
        _appointments = appointments ?? [],
        _patients = patients ?? [],
        _doctors = doctors ?? [];

  List<Appointment> get appointments => _appointments;
  List<Patient> get patients => _patients;
  List<Doctor> get doctors => _doctors;

  void loadData() {
    _patients = _hospitalFiles.loadPatients();
    _doctors = _hospitalFiles.loadDoctors();
    _appointments = _hospitalFiles.loadAppointments();
  }

  void saveData() {
    _hospitalFiles.savePatients(patients);
    _hospitalFiles.saveDoctors(doctors);
    _hospitalFiles.saveAppointments(appointments);
  }

  Doctor findDoctorById(String doctorId) {
    try {
      return _doctors.firstWhere((d) => d.id == doctorId);
    } catch (e) {
      throw Exception("Doctor with $doctorId ID not found");
    }
  }

  Doctor findDoctorByName(String doctorName) {
    try {
      return _doctors.firstWhere((d) =>
          d.fullName.toLowerCase().trim() == doctorName.toLowerCase().trim());
    } catch (e) {
      throw Exception("Doctor with this name: $doctorName not found");
    }
  }

  Patient findpatientById(String patientId) {
    try {
      return _patients.firstWhere((p) => p.id == patientId);
    } catch (e) {
      throw Exception("Patient with $patientId ID not found");
    }
  }

  Patient findpatientByName(String patientName) {
    try {
      return _patients.firstWhere((p) =>
          p.fullName.toLowerCase().trim() == patientName.toLowerCase().trim());
    } catch (e) {
      throw Exception("Patient with this name: $patientName not found");
    }
  }

  void cancelledAppointment(Appointment appointment) {
    for (var doctor in _doctors) {
      if (appointment.doctorId == doctor.id) {
        doctor.occupiedTime.remove(appointment.time);
      }
    }

    appointment.statusUpdate = Status.Cancelled;
  }

  List<Appointment> findAllAppointmentByPatientId(String patientId) {
    final List<Appointment> patientAppointments = [];
    for (var appointment in _appointments) {
      if (patientId == appointment.patientId) {
        patientAppointments.add(appointment);
      }
    }

    if (patientAppointments.isNotEmpty) {
      return patientAppointments;
    } else {
      throw Exception("Patient has no appointment booked before");
    }
  }

  List<Appointment> findPatientBookedAppointment(String patientId) {
    final List<Appointment> bookedAppointment = [];
    for (var appointment in _appointments) {
      if (patientId == appointment.patientId &&
          appointment.status == Status.Booked) {
        bookedAppointment.add(appointment);
      }
    }

    if (bookedAppointment.isNotEmpty) {
      return bookedAppointment;
    } else {
      throw Exception("Patient currently have not booked any new appointment");
    }
  }

  List<Doctor> findDoctorBySpecialization(String specialization) {
    final List<Doctor> specializeDoctors = [];
    for (var doctor in _doctors) {
      if (doctor.specialization.toLowerCase().trim() ==
          specialization.toLowerCase().trim()) {
        specializeDoctors.add(doctor);
      }
    }

    if (specializeDoctors.isNotEmpty) {
      return specializeDoctors;
    } else {
      throw Exception(
          "There are no doctors with this $specialization specialization");
    }
  }

  List<String> findListofSpecialization() {
    final List<String> specializations = [];
    for (var doctor in doctors) {
      if (!specializations.contains(doctor.specialization)) {
        specializations.add(doctor.specialization);
      }
    }

    if (specializations.isNotEmpty) {
      return specializations;
    } else {
      throw Exception("There no known specialization in this hospital");
    }
  }

  void bookedAppointment(
      Patient patient, Doctor doctor, DateTime schedule, String reason) {
    doctor.occupiedTime.add(schedule);

    Patient checkPatient = _patients.firstWhere(
        (p) =>
            p.fullName.toLowerCase().trim() ==
            patient.fullName.toLowerCase().trim(),
        orElse: () => patient);

    if (!_patients.contains(checkPatient)) {
      _patients.add(patient);
    } else {
      patient = checkPatient;
    }

    Appointment appointment = Appointment(
      time: schedule,
      doctorId: doctor.id,
      patientId: patient.id,
      reason: reason,
    );

    _appointments.add(appointment);
  }

  void changeAppointmentSchedule(Appointment appointment, Doctor doctor,
      String reason, DateTime newSchedule) {
    for (var theDoctor in _doctors) {
      if (doctor.fullName.toLowerCase().trim() ==
          theDoctor.fullName.toLowerCase().trim()) {
        doctor.occupiedTime.remove(appointment.time);
        doctor.occupiedTime.add(newSchedule);
      }
    }

    appointment.reasonUpdate =
        appointment.reason + "\nReason that schedule change: " + reason;
    appointment.schedule = newSchedule;
  }

  void updateAfterAppointment(String illness, String prescription,
      Doctor doctor, Patient patient, Appointment appointment) {
    for (var theDoctor in _doctors) {
      if (doctor.fullName.toLowerCase().trim() ==
          theDoctor.fullName.toLowerCase().trim()) {
        doctor.occupiedTime.remove(appointment.time);
      }
    }

    for (var thePatient in _patients) {
      if (patient.fullName.toLowerCase().trim() ==
          thePatient.fullName.toLowerCase().trim()) {
        patient.illnessUpdate = illness;
      }
    }

    appointment.prescriptionUpdate = prescription;
    appointment.statusUpdate = Status.Completed;
  }

  void updatePatient(
      String name, int age, String phoneNum, String illness, Patient patient) {
    for (var thePatient in _patients) {
      if (patient.fullName.toLowerCase().trim() ==
          thePatient.fullName.toLowerCase().trim()) {
        patient.fullNameUpdate = name;
        patient.ageUpdate = age;
        patient.illnessUpdate = illness;
      }
    }
  }
}
