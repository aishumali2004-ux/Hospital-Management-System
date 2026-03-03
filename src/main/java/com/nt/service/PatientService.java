package com.nt.service;

import com.nt.entity.Patient;
import java.util.List;

public interface PatientService {
    Patient save(Patient patient);
    Patient findById(Long id);
    List<Patient> findAll();
    void deleteById(Long id);
    List<Patient> findByName(String name);
    List<Patient> findByGender(String gender);
    List<Patient> findByAddress(String address);
    List<Patient> search(String keyword);
}
