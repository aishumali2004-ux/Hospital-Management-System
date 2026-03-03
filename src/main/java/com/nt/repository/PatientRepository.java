package com.nt.repository;

import com.nt.entity.Patient;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface PatientRepository extends JpaRepository<Patient, Long> {
    List<Patient> findByNameContainingIgnoreCase(String name);
    List<Patient> findByGender(String gender);
    
    List<Patient> findByNameContainingIgnoreCaseOrPhoneContainingIgnoreCase(String name, String phone);

    // Optional: search by gender
    List<Patient> findByGenderIgnoreCase(String gender);

    // Optional: search by address
    List<Patient> findByAddressContainingIgnoreCase(String address);
}
