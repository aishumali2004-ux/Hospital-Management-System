package com.nt.repository;


import com.nt.entity.Appointment;
import org.springframework.data.jpa.repository.JpaRepository;

import java.time.LocalDateTime;
import java.util.List;


public interface AppointmentRepository extends JpaRepository<Appointment, Long> {

List<Appointment> findByDoctorId(Long doctorId);
List<Appointment> findByPatientId(Long patientId);
List<Appointment> findByStatus(String status);
List<Appointment> findByAppointmentTimeAfter(LocalDateTime dateTime);
}