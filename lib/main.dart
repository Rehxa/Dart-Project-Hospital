import './data/hospitalRepository.dart';
import './domain/hospital.dart';
import './ui/hospitalConsole.dart';

void main() {
  HospitalRepository hospitalRepo = HospitalRepository(
      appointmentFile: "./data/appointments.json",
      patientFile: "./data/patients.json",
      doctorFile: "./data/doctors.json");

  Hospital hospital = Hospital(name: "Hosta", hospitalFiles: hospitalRepo);

  HospitalConsole hospitalConsole = HospitalConsole(hospital: hospital);

  hospitalConsole.main();
}
