package com.nt.controller;

import com.nt.entity.Patient;
import com.nt.service.PatientService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/patients")
public class PatientController {

    private final PatientService patientService;

    public PatientController(PatientService patientService) {
        this.patientService = patientService;
    }

    private boolean isNotLoggedIn(HttpSession session) {
        return session.getAttribute("loggedInUser") == null;
    }

    // ✅ LIST all patients
    @GetMapping
    public String listPatients(HttpSession session, Model model) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        model.addAttribute("patients", patientService.findAll());
        return "patients/list";
    }

    // ✅ SHOW form to create patient
    @GetMapping("/new")
    public String showCreateForm(HttpSession session, Model model) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        model.addAttribute("patient", new Patient());
        return "patients/form";
    }

    // ✅ SAVE patient
    @PostMapping("/save")
    public String createOrUpdatePatient(HttpSession session, @ModelAttribute("patient") Patient patient) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        patientService.save(patient);
        return "redirect:/patients";
    }

    // ✅ EDIT patient
    @GetMapping("/edit/{id}")
    public String editPatient(HttpSession session, @PathVariable Long id, Model model) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        model.addAttribute("patient", patientService.findById(id));
        return "patients/form";
    }

    // ✅ DELETE patient
    @GetMapping("/delete/{id}")
    public String deletePatient(HttpSession session, @PathVariable Long id) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        patientService.deleteById(id);
        return "redirect:/patients";
    }

    // ✅ VIEW patient details
    @GetMapping("/{id}")
    public String viewPatient(HttpSession session, @PathVariable Long id, Model model) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        model.addAttribute("patient", patientService.findById(id));
        return "patients/view";
    }

    // ✅ SEARCH patients
    @GetMapping("/search")
    public String searchPatients(HttpSession session, @RequestParam("keyword") String keyword, Model model) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        model.addAttribute("patients", patientService.search(keyword));
        return "patients/list";
    }
}
