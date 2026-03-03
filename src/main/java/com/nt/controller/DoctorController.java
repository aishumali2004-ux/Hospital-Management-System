package com.nt.controller;

import com.nt.entity.Doctor;
import com.nt.service.DoctorService;
import jakarta.servlet.http.HttpSession;
import java.util.List;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/doctors")
public class DoctorController {

    private final DoctorService doctorService;

    public DoctorController(DoctorService doctorService) {
        this.doctorService = doctorService;
    }

    // Utility method to check login
    private boolean isNotLoggedIn(HttpSession session) {
        return session.getAttribute("loggedInUser") == null;
    }

    // ---------------- CRUD OPERATIONS ----------------

    // LIST all doctors
    @GetMapping
    public String listDoctors(HttpSession session, Model model) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        model.addAttribute("doctors", doctorService.findAll());
        return "doctors/list";
    }

    // SHOW form to create a new doctor
    @GetMapping("/new")
    public String showCreateForm(HttpSession session, Model model) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        model.addAttribute("doctor", new Doctor());
        return "doctors/form";
    }

    // SAVE doctor (create or update)
    @PostMapping("/save")
    public String createOrUpdateDoctor(HttpSession session, @ModelAttribute("doctor") Doctor doctor) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        doctorService.save(doctor);
        return "redirect:/doctors";
    }

    // EDIT doctor
    @GetMapping("/edit/{id}")
    public String editDoctor(HttpSession session, @PathVariable Long id, Model model) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        Doctor doctor = doctorService.findById(id);
        if (doctor == null) {
            model.addAttribute("errorMessage", "Doctor not found with ID: " + id);
            return "doctors/list";
        }
        model.addAttribute("doctor", doctor);
        return "doctors/form";
    }

    // DELETE doctor
    @GetMapping("/delete/{id}")
    public String deleteDoctor(HttpSession session, @PathVariable Long id) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        doctorService.deleteById(id);
        return "redirect:/doctors";
    }

    // ---------------- SEARCH OPERATIONS ----------------

    // Search doctor by ID → single doctor view
    @GetMapping("/searchById")
    public String searchById(HttpSession session,
                             @RequestParam Long id,
                             Model model) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        Doctor doctor = doctorService.findById(id);
        if (doctor != null) {
            model.addAttribute("doctor", doctor);
        } else {
            model.addAttribute("errorMessage", "Doctor not found with ID: " + id);
        }
        return "doctors/doctorDetails";
    }

    // Search doctors by experience → list view
    @GetMapping("/searchByExp")
    public String searchByExp(HttpSession session,
                              @RequestParam Integer experience,
                              Model model) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        List<Doctor> doctors = doctorService.findByExperience(experience);
        model.addAttribute("doctors", doctors);
        return "doctors/list";
    }

    // Search doctors by degree → list view
    @GetMapping("/searchByDegree")
    public String searchByDegree(HttpSession session,
                                 @RequestParam String degree,
                                 Model model) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        List<Doctor> doctors = doctorService.findByDegree(degree);
        model.addAttribute("doctors", doctors);
        return "doctors/list";
    }

    // Search doctors by specialty → list view
    @GetMapping("/searchBySpecialty")
    public String searchBySpecialty(HttpSession session,
                                    @RequestParam String specialty,
                                    Model model) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        List<Doctor> doctors = doctorService.findBySpecialty(specialty);
        model.addAttribute("doctors", doctors);
        return "doctors/list";
    }
}
