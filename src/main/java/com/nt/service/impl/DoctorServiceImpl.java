package com.nt.service.impl;


import com.nt.entity.Doctor;
import com.nt.repository.DoctorRepository;
import com.nt.service.DoctorService;
import org.springframework.stereotype.Service;
import java.util.List;


@Service
public class DoctorServiceImpl implements DoctorService {
private final DoctorRepository repo;
public DoctorServiceImpl(DoctorRepository repo) { this.repo = repo; }


@Override
public Doctor save(Doctor doctor) { return repo.save(doctor); }
@Override
public Doctor findById(Long id) { return repo.findById(id).orElse(null); }
@Override
public List<Doctor> findAll() { return repo.findAll(); }
@Override
public void deleteById(Long id) { repo.deleteById(id); }

@Override
public List<Doctor> findByExperience(Integer exp) {
    return repo.findByExperienceGreaterThanEqual(exp);
}

@Override
public List<Doctor> findByDegree(String degree) {
    return repo.findByDegree(degree);
}

@Override
public List<Doctor> findBySpecialty(String specialty) {
    return repo.findBySpecialty(specialty);
}}