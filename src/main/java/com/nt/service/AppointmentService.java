package com.nt.service;

import com.nt.entity.Appointment;
import java.time.LocalDateTime;
import java.util.List;

public interface AppointmentService {
    Appointment save(Appointment appointment);
    Appointment findById(Long id);
    List<Appointment> findAll();
    void deleteById(Long id);

    List<Appointment> findByDoctorId(Long doctorId);
    List<Appointment> findByPatientId(Long patientId);
    List<Appointment> findByStatus(String status);
    List<Appointment> findUpcomingAppointments(LocalDateTime fromTime);
    
}
