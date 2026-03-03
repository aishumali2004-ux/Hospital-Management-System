package com.nt.service.impl;

import com.nt.entity.Appointment;
import com.nt.repository.AppointmentRepository;
import com.nt.service.AppointmentService;
import org.springframework.stereotype.Service;
import java.time.LocalDateTime;
import java.util.List;

@Service
public class AppointmentServiceImpl implements AppointmentService {
    private final AppointmentRepository repo;
    public AppointmentServiceImpl(AppointmentRepository repo) { this.repo = repo; }

    @Override
    public Appointment save(Appointment appointment) { return repo.save(appointment); }
    @Override
    public Appointment findById(Long id) { return repo.findById(id).orElse(null); }
    @Override
    public List<Appointment> findAll() { return repo.findAll(); }
    @Override
    public void deleteById(Long id) { repo.deleteById(id); }
    @Override
    public List<Appointment> findByDoctorId(Long doctorId) { return repo.findByDoctorId(doctorId); }
    @Override
    public List<Appointment> findByPatientId(Long patientId) { return repo.findByPatientId(patientId); }
    @Override
    public List<Appointment> findByStatus(String status) { return repo.findByStatus(status); }
    @Override
    public List<Appointment> findUpcomingAppointments(LocalDateTime fromTime) { return repo.findByAppointmentTimeAfter(fromTime); }


}


