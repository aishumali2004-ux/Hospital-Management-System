package com.nt.entity;


import jakarta.persistence.*;
import java.time.LocalDateTime;


@Entity
public class Appointment {
@Id
@GeneratedValue(strategy = GenerationType.IDENTITY)
private Long id;


@ManyToOne
private Doctor doctor;


@ManyToOne
private Patient patient;


private LocalDateTime appointmentTime;
private String status; // SCHEDULED, COMPLETED, CANCELLED


// getters/setters
}