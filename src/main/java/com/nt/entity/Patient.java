package com.nt.entity;


import jakarta.persistence.*;
import java.time.LocalDate;
import lombok.Data;



@Entity
public class Patient {
@Id
@GeneratedValue(strategy = GenerationType.IDENTITY)
private Long id;
private String name;
private String gender;
private LocalDate dob;
private String phone;
private String address;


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
public String getGender() {
	return gender;
}
public void setGender(String gender) {
	this.gender = gender;
}
public LocalDate getDob() {
	return dob;
}
public void setDob(LocalDate dob) {
	this.dob = dob;
}
public String getPhone() {
	return phone;
}
public void setPhone(String phone) {
	this.phone = phone;
}
public String getAddress() {
	return address;
}
public void setAddress(String address) {
	this.address = address;
}
public Patient(Long id, String name, String gender, LocalDate dob, String phone, String address) {
	super();
	this.id = id;
	this.name = name;
	this.gender = gender;
	this.dob = dob;
	this.phone = phone;
	this.address = address;
}
public Patient() {
	// TODO Auto-generated constructor stub
}


// getters/setters
}