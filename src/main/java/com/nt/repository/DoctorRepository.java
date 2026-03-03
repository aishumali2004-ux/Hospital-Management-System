package com.nt.repository;


import com.nt.entity.Doctor;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;


public interface DoctorRepository extends JpaRepository<Doctor, Long> {
List<Doctor> findBySpecialty(String specialty);
List<Doctor> findByDegree(String degree);
//Select by experience greater than or equal
List<Doctor> findByExperienceGreaterThanEqual(Integer experience);
}
