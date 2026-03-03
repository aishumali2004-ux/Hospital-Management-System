package com.nt.controller;

import com.nt.entity.Appointment;
import com.nt.entity.Doctor;
import com.nt.entity.Patient;
import com.nt.service.AppointmentService;
import com.nt.service.DoctorService;
import com.nt.service.PatientService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.List;

@Controller
@RequestMapping("/appointments")
public class AppointmentController {

    private final AppointmentService appointmentService;
    private final DoctorService doctorService;
    private final PatientService patientService;

    public AppointmentController(AppointmentService appointmentService,
                                 DoctorService doctorService,
                                 PatientService patientService) {
        this.appointmentService = appointmentService;
        this.doctorService = doctorService;
        this.patientService = patientService;
    }

    private boolean isNotLoggedIn(HttpSession session) {
        return session.getAttribute("loggedInUser") == null;
    }

    @GetMapping
    public String listAppointments(HttpSession session, Model model) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        model.addAttribute("appointments", appointmentService.findAll());
        return "appointments/list";
    }

    @GetMapping("/new")
    public String showCreateForm(HttpSession session, Model model) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        model.addAttribute("appointment", new Appointment());
        model.addAttribute("doctors", doctorService.findAll());
        model.addAttribute("patients", patientService.findAll());
        return "appointments/form";
    }

    @PostMapping("/save")
    public String createOrUpdateAppointment(HttpSession session,
                                            @ModelAttribute("appointment") Appointment appointment) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        appointmentService.save(appointment);
        return "redirect:/appointments";
    }

    @GetMapping("/edit/{id}")
    public String editAppointment(HttpSession session, @PathVariable Long id, Model model) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        model.addAttribute("appointment", appointmentService.findById(id));
        model.addAttribute("doctors", doctorService.findAll());
        model.addAttribute("patients", patientService.findAll());
        return "appointments/form";
    }

    @GetMapping("/delete/{id}")
    public String deleteAppointment(HttpSession session, @PathVariable Long id) {
        if (isNotLoggedIn(session)) return "redirect:/login";
        appointmentService.deleteById(id);
        return "redirect:/appointments";
    }
}
