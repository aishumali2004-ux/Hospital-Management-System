package com.nt.entity;


import jakarta.persistence.*;


@Entity
public class Doctor {
@Id
@GeneratedValue(strategy = GenerationType.IDENTITY)
private Long id;
private String name;
private String degree;
private String specialty;
private Integer experience; // years
private Double fee;
public Long getId() {
	return id;
}
public void setId(Long id) {
	this.id = id;
}
public String getName() {
	return name;
}
public void setName(String name) {
	this.name = name;
}
public String getDegree() {
	return degree;
}
public void setDegree(String degree) {
	this.degree = degree;
}
public String getSpecialty() {
	return specialty;
}
public void setSpecialty(String specialty) {
	this.specialty = specialty;
}
public Integer getExperience() {
	return experience;
}
public void setExperience(Integer experience) {
	this.experience = experience;
}
public Double getFee() {
	return fee;
}
public void setFee(Double fee) {
	this.fee = fee;
}
public Doctor(Long id, String name, String degree, String specialty, Integer experience, Double fee) {
	super();
	this.id = id;
	this.name = name;
	this.degree = degree;
	this.specialty = specialty;
	this.experience = experience;
	this.fee = fee;
}
public Doctor() {
	// TODO Auto-generated constructor stub
}


// getters/setters
// constructors
}