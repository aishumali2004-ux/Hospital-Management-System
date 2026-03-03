package com.nt.service.impl;

import com.nt.entity.Patient;
import com.nt.repository.PatientRepository;
import com.nt.service.PatientService;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class PatientServiceImpl implements PatientService {
    private final PatientRepository repo;
    public PatientServiceImpl(PatientRepository repo) { this.repo = repo; }

    @Override
    public Patient save(Patient patient) { return repo.save(patient); }
    @Override
    public Patient findById(Long id) { return repo.findById(id).orElse(null); }
    @Override
    public List<Patient> findAll() { return repo.findAll(); }
    @Override
    public void deleteById(Long id) { repo.deleteById(id); }
    @Override
    public List<Patient> findByName(String name) { return repo.findByNameContainingIgnoreCase(name); }
    @Override
    public List<Patient> findByGender(String gender) { return repo.findByGender(gender); }
    @Override
    public List<Patient> findByAddress(String address) { return repo.findByAddressContainingIgnoreCase(address); }
    @Override
    public List<Patient> search(String keyword) {
        return repo.findByNameContainingIgnoreCaseOrPhoneContainingIgnoreCase(keyword, keyword);}
    
   

}
