import 'dart:io';

import '../domain/hospital.dart';
import '../domain/patient.dart';
import '../domain/doctor.dart';
import '../domain/appointment.dart';

class HospitalConsole {
  final Hospital hospital;
  HospitalConsole({required this.hospital});

  void clearScreen() {
    Duration duration = Duration(milliseconds: 100);
    sleep(duration);
    print("\x1B[2J\x1B[0;0H"); // ANSI clear
  }

  void bookAppointmentConsole() {
    DateTime appointmentDate;
    DateTime birthDate;
    bool isDoctorAvailable = false;
    Patient patient;
    Duration duration = Duration(milliseconds: 100);

    print("\n==========BOOKING APPOINTMET===========");

    sleep(duration);

    stdout.write("New or Old patient (n/o): ");
    String answerInput = stdin.readLineSync()!;

    if (answerInput.toLowerCase().trim() == "n") {
      sleep(duration);

      stdout.write("Enter patient's name: ");
      String patientName = stdin.readLineSync()!;

      stdout.write("Enter patient's gender: ");
      String patientGender = stdin.readLineSync()!;

      stdout.write("Enter patient age: ");
      String inputAge = stdin.readLineSync()!;
      int patientAge = int.parse(inputAge);

      stdout.write("Enter birth date: ");
      String birthDateInput = stdin.readLineSync()!;

      try {
        birthDate = DateTime.parse(birthDateInput);
      } catch (e) {
        throw Exception("Invalid date format. Please use YYYY-MM-DD");
      }

      stdout.write("Enter patient's phone number: ");
      String patientPhoneNum = stdin.readLineSync()!;
      patient = Patient(
          fullName: patientName,
          phoneNum: patientPhoneNum,
          age: patientAge,
          gender: patientGender,
          birthDate: birthDate);
    } else {
      stdout.write("Search patient by name: ");
      String patientName = stdin.readLineSync()!;

      patient = hospital.findpatientByName(patientName);
    }

    searchDoctorBySpecializationConsole();

    sleep(duration);

    stdout.write("Enter doctor's name: ");
    String doctorName = stdin.readLineSync()!;

    final Doctor doctor = hospital.findDoctorByName(doctorName);

    stdout.write("Enter reason: ");
    String reason = stdin.readLineSync()!;

    do {
      stdout.write("Enter appointment date (YYYY-MM-DD HH:MM): ");
      String dateTime = stdin.readLineSync()!;

      try {
        appointmentDate = DateTime.parse(dateTime);
      } catch (e) {
        throw Exception("Invalid date format. Please use YYYY-MM-DD HH:MM");
      }

      if (appointmentDate.isBefore(DateTime.now())) {
        throw Exception("Please make future appointmet");
      }

      isDoctorAvailable = doctor.checkAvailablity(appointmentDate);

      if (!isDoctorAvailable) {
        print("Doctor isn't available in this time. please pick another time");
      }
    } while (!isDoctorAvailable);

    hospital.bookedAppointment(patient, doctor, appointmentDate, reason);

    print(
      "Appointment booked successfully for ${patient.fullName} with Dr. ${doctor.fullName}!",
    );
  }

  void cancelledAppointmentConsole() {
    Duration duration = Duration(milliseconds: 100);

    print("\n==========CANCEL APPOINTMENT==========");
    sleep(duration);

    stdout.write("Enter patient's name:");
    String patientName = stdin.readLineSync()!;

    Patient patient = hospital.findpatientByName(patientName);

    List<Appointment> patientAppointments =
        hospital.findPatientBookedAppointment(patient.id);

    for (var appointment in patientAppointments) {
      showAppointmentConsole(appointment);

      sleep(duration);

      stdout.write("Do you want to CANCELLED this appointment? y/n: ");
      String answer = stdin.readLineSync()!;

      if (answer.toLowerCase().trim() == "y") {
        hospital.cancelledAppointment(appointment);
        showAppointmentConsole(appointment);
        print("Appointment has been cancelled");
      }
    }
  }

  void updateAfterAppointmentConsole() {
    Duration duration = Duration(milliseconds: 100);

    print("\n======UPDATE APPOINTMENT======");
    sleep(duration);

    stdout.write("Enter patient's name:");
    String patientName = stdin.readLineSync()!;

    Patient patient = hospital.findpatientByName(patientName);

    List<Appointment> patientAppointments =
        hospital.findPatientBookedAppointment(patient.id);

    for (var appointment in patientAppointments) {
      showAppointmentConsole(appointment);

      sleep(duration);

      stdout.write("Do you want to update this appointment? y/n: ");
      String answer = stdin.readLineSync()!;

      if (answer.toLowerCase().trim() == "y") {
        sleep(duration);

        stdout.write("Write prescription for patient: ");
        String prescription = stdin.readLineSync()!;

        stdout.write("Enter patient's illness: ");
        String illness = stdin.readLineSync()!;

        Doctor doctor = hospital.findDoctorById(appointment.doctorId);

        hospital.updateAfterAppointment(
            illness, prescription, doctor, patient, appointment);
        showAppointmentConsole(appointment);
        print("Appointment has been updated\n");
      }
    }
  }

  void changeAppointmentScheduleConsole() {
    DateTime appointmentDate;
    bool isDoctorAvailable = false;
    Duration duration = Duration(milliseconds: 100);

    print("\n======CHANGE APPOINTMENT SCHEDULE======");

    sleep(duration);

    stdout.write("Enter patient's name:");
    String patientName = stdin.readLineSync()!;

    Patient patient = hospital.findpatientByName(patientName);

    List<Appointment> patientAppointments =
        hospital.findPatientBookedAppointment(patient.id);

    for (var appointment in patientAppointments) {
      showAppointmentConsole(appointment);

      sleep(duration);

      stdout.write(
          "Do you want to reschedul this appointment to another time? y/n: ");
      String answer = stdin.readLineSync()!;

      if (answer.toLowerCase().trim() == "y") {
        do {
          sleep(duration);

          stdout.write("Why do the patient want to change the schedule?: ");
          String reason = stdin.readLineSync()!;

          stdout.write("What do the patient want to change the schedule to?: ");
          String dateTime = stdin.readLineSync()!;

          try {
            appointmentDate = DateTime.parse(dateTime);
          } catch (e) {
            throw Exception("Invalid date format. Please use YYYY-MM-DD HH:MM");
          }

          if (appointmentDate.isBefore(DateTime.now())) {
            throw Exception("Please make future appointmet");
          }

          Doctor doctor = hospital.findDoctorById(appointment.doctorId);

          isDoctorAvailable = doctor.checkAvailablity(appointment.time);

          if (!isDoctorAvailable) {
            print(
                "Doctor isn't available in this time. please pick another time");
          } else {
            hospital.changeAppointmentSchedule(
                appointment, doctor, reason, appointmentDate);
            showAppointmentConsole(appointment);
            print("Appointment has been reschedule");
          }
        } while (!isDoctorAvailable);
      }
    }
  }

  void searchPatientByNameConsole() {
    Duration duration = Duration(milliseconds: 100);

    print("\n======SEARCH PATIENT BY NAME=====");

    sleep(duration);

    stdout.write("Search patient by name: ");
    String patientName = stdin.readLineSync()!;

    Patient findPatient = hospital.findpatientByName(patientName);

    showPatientConsole(findPatient);
  }

  void updatePatientConsole() {
    Duration duration = Duration(milliseconds: 100);

    print("\n======UPDATE PATIENT======");

    sleep(duration);

    stdout.write("Search patient by name: ");
    String patientName = stdin.readLineSync()!;

    Patient findPatient = hospital.findpatientByName(patientName);

    showPatientConsole(findPatient);
    sleep(duration);

    stdout.write("Enter new Patient's name: ");
    String name = stdin.readLineSync()!;

    stdout.write("Update age: ");
    String ageInput = stdin.readLineSync()!;
    int age = int.parse(ageInput);

    stdout.write("Enter new phone number: ");
    String phoneNum = stdin.readLineSync()!;

    stdout.write("Update illness: ");
    String illness = stdin.readLineSync()!;

    hospital.updatePatient(name, age, phoneNum, illness, findPatient);
    Patient patient = hospital.findpatientByName(name);
    showPatientConsole(patient);
  }

  void showPatientBookedAppointmentConsole() {
    Duration duration = Duration(milliseconds: 100);

    print("\n=========PATIENT BOOKED APPOINTMENT=========");

    sleep(duration);

    stdout.write("Search patient by name: ");
    String patientName = stdin.readLineSync()!;

    Patient findPatient = hospital.findpatientByName(patientName);

    List<Appointment> patientBookedPatient =
        hospital.findPatientBookedAppointment(findPatient.id);

    for (var appointment in patientBookedPatient) {
      showAppointmentConsole(appointment);
    }
  }

  void showAppointmentHistoryConsole() {
    Duration duration = Duration(milliseconds: 100);

    print("\n=========PATIENT HISTORY=========");

    sleep(duration);

    stdout.write("Search patient by name: ");
    String patientName = stdin.readLineSync()!;

    Patient findPatient = hospital.findpatientByName(patientName);

    List<Appointment> appointmentHistory =
        hospital.findAllAppointmentByPatientId(findPatient.id);
    print("===========HISTORY============");
    for (var appointment in appointmentHistory) {
      showAppointmentConsole(appointment);
    }
  }

  void searchDoctorBySpecializationConsole() {
    List<String> specializations = hospital.findListofSpecialization();

    print("\n========DOCTOR SPECIALIZATION========");
    for (var specialization in specializations) {
      print("$specialization");
    }

    Duration duration = Duration(milliseconds: 100);
    sleep(duration);

    stdout.write("Enter Specialization of doctors: ");
    String specialization = stdin.readLineSync()!;

    List<Doctor> specializeDoctors =
        hospital.findDoctorBySpecialization(specialization);

    for (var doctor in specializeDoctors) {
      showDoctorConsole(doctor);
    }
  }

  void showDoctorConsole(Doctor doctor) {
    String formatBirthDate = doctor.birthDate.toString().split(" ")[0];
    print("============DOCTOR============");
    print("ID: ${doctor.id}");
    print("name: ${doctor.fullName}");
    print("Gender: ${doctor.gender}");
    print("Age: ${doctor.age}");
    print("Birth Date: ${formatBirthDate}");
    print("Phone number: ${doctor.phoneNum}");
    print("Specialization: ${doctor.specialization}");
    print("-------Time Occupied-------");
    for (var time in doctor.occupiedTime) {
      print("$time");
    }
    print("==============================\n");
  }

  void showPatientConsole(Patient patient) {
    String formatBirthDate = patient.birthDate.toString().split(" ")[0];
    print("===========PATIENT===========");
    print("ID: ${patient.id}");
    print("name: ${patient.fullName}");
    print("Gender: ${patient.gender}");
    print("Age: ${patient.age}");
    print("Birth Date: ${formatBirthDate}");
    print("Phone number: ${patient.phoneNum}");
    print("Illness: ${patient.illness}");
    print("==============================\n");
  }

  void showAppointmentConsole(Appointment appointment) {
    Patient patient = hospital.findpatientById(appointment.patientId);

    Doctor doctor = hospital.findDoctorById(appointment.doctorId);

    print("===========APPOINTMENT===========");
    print("ID: ${appointment.id}");
    print("Date: ${appointment.time}");
    print("---------------------------------");
    print("Patient: ${patient.fullName}");
    print("Doctor: ${doctor.fullName}");
    print("---------------------------------");
    print("Status: ${appointment.status.name}");
    print("Reason: ${appointment.reason}");
    print("Prescription: ${appointment.prescription}");
    print("=================================\n");
  }

  void addDoctorConsole() {
    Duration duration = Duration(milliseconds: 100);
    DateTime birthDate;

    print("=========ADD DOCTOR=========");

    sleep(duration);

    stdout.write("Enter doctor name: ");
    String name = stdin.readLineSync()!;

    stdout.write("Enter gender: ");
    String gender = stdin.readLineSync()!;

    stdout.write("Enter age: ");
    String ageInput = stdin.readLineSync()!;
    int age = int.parse(ageInput);

    stdout.write("Enter birth date: ");
    String birthDateInput = stdin.readLineSync()!;

    try {
      birthDate = DateTime.parse(birthDateInput);
    } catch (e) {
      throw Exception("Invalid date format. Please use YYYY-MM-DD");
    }

    stdout.write("Enter phone number: ");
    String phone = stdin.readLineSync()!;

    stdout.write("Enter specialization: ");
    String specialization = stdin.readLineSync()!;

    Doctor doctor = Doctor(
      fullName: name,
      gender: gender,
      age: age,
      birthDate: birthDate,
      phoneNum: phone,
      specialization: specialization,
    );

    bool isDoctorExist = hospital.doctors.any((d) => d.fullName == name);
    if (!isDoctorExist) {
      hospital.doctors.add(doctor);
    } else {
      throw Exception("Doctor is already has within the system");
    }

    print("Doctor added successfully!\n");
  }

  void appointmentUi() {
    Duration duration = Duration(milliseconds: 100);
    bool isExit = false;
    do {
      print("============APPOINTMENT============");
      print("1. Booked appointment");
      print("2. Cancel appointment");
      print("3. Change appointment schedule");
      print("4. Update appointment");
      print("5. Exit to main");
      print("===================================");

      sleep(duration);

      stdout.write("Enter number: ");
      String choiceInput = stdin.readLineSync()!;
      int? choice = int.tryParse(choiceInput);

      if (choice == null) {
        throw Exception(
            "Invalid input,Please pick a number within the option.\n");
      }

      switch (choice) {
        case 1:
          clearScreen();
          bookAppointmentConsole();
          break;

        case 2:
          clearScreen();
          cancelledAppointmentConsole();
          break;

        case 3:
          clearScreen();
          changeAppointmentScheduleConsole();
          break;

        case 4:
          clearScreen();
          updateAfterAppointmentConsole();

          break;
        case 5:
          clearScreen();
          return;

        default:
          throw Exception("Invalid input, please pick within the option");
      }
    } while (!isExit);
  }

  void patientUi() {
    Duration duration = Duration(milliseconds: 100);
    bool isExit = false;
    do {
      print("==============PATIENT==============");
      print("1. Search patient by name");
      print("2. Patient's appointment history");
      print("3. Show patient booked appointment");
      print("4. Update patient");
      print("5. Exit to main");
      print("===================================");

      sleep(duration);

      stdout.write("Enter number: ");
      String choiceInput = stdin.readLineSync()!;
      int? choice = int.tryParse(choiceInput);

      if (choice == null) {
        throw Exception(
            "Invalid input,Please pick a number within the option.\n");
      }

      switch (choice) {
        case 1:
          clearScreen();
          searchPatientByNameConsole();
          break;

        case 2:
          clearScreen();
          showAppointmentHistoryConsole();
          break;

        case 3:
          clearScreen();
          showPatientBookedAppointmentConsole();
          break;

        case 4:
          clearScreen();
          updatePatientConsole();
          break;

        case 5:
          clearScreen();
          return;

        default:
          throw Exception("Invalid input, please pick within the option");
      }
    } while (!isExit);
  }

  void doctorUi() {
    bool isExit = false;
    Duration duration = Duration(milliseconds: 100);
    do {
      print("==============DOCTOR===============");
      print("1. Add new doctor");
      print("2. Search doctor specialization");
      print("3. Exit to main");
      print("===================================");

      sleep(duration);

      stdout.write("Enter number: ");
      String choiceInput = stdin.readLineSync()!;
      int? choice = int.tryParse(choiceInput);

      if (choice == null) {
        throw Exception(
            "Invalid input,Please pick a number within the option.\n");
      }

      switch (choice) {
        case 1:
          clearScreen();
          addDoctorConsole();
          break;

        case 2:
          clearScreen();
          searchDoctorBySpecializationConsole();
          break;

        case 3:
          clearScreen();
          return;

        default:
          throw Exception("Invalid input, please pick within the option");
      }
    } while (!isExit);
  }

  void main() {
    bool isExit = false;
    hospital.loadData();
    Duration duration = Duration(milliseconds: 100);

    do {
      print("========Welcome to ${hospital.name}========");
      print("1. Manage patient's appointment");
      print("2. Manage patient");
      print("3. Manage doctor");
      print("4. Exit and save program");
      print("===================================");

      sleep(duration);

      stdout.write("Enter number: ");
      String? choiceInput = stdin.readLineSync()!;
      int? choice = int.tryParse(choiceInput);

      if (choice == null) {
        throw Exception(
            "Invalid input,Please pick a number within the option.\n");
      }

      switch (choice) {
        case 1:
          clearScreen();
          appointmentUi();
          break;

        case 2:
          clearScreen();
          patientUi();
          break;

        case 3:
          clearScreen();
          doctorUi();
          break;

        case 4:
          print("Exiting program");
          isExit = true;
          hospital.saveData();
          break;

        default:
          throw Exception("Invalid input, please pick within the option");
      }
    } while (!isExit);
  }
}
