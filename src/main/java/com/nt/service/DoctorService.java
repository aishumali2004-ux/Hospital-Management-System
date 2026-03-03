package com.nt.service;


import com.nt.entity.Doctor;
import java.util.List;


public interface DoctorService {
Doctor save(Doctor doctor);
Doctor findById(Long id);
List<Doctor> findAll();
void deleteById(Long id);
List<Doctor> findByExperience(Integer exp);
List<Doctor> findByDegree(String degree);
List<Doctor> findBySpecialty(String specialty);
}