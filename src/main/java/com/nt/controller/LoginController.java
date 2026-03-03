//package com.nt.controller;
//
//import jakarta.servlet.http.HttpSession;
//import org.springframework.stereotype.Controller;
//import org.springframework.ui.Model;
//import org.springframework.web.bind.annotation.*;
//
//@Controller
//public class LoginController {
//
//    // Show login page
//    @GetMapping("/login")
//    public String showLoginPage() {
//        return "login"; // /WEB-INF/views/login.jsp
//    }
//
//    // Handle login form
//    @PostMapping("/login")
//    public String processLogin(
//            @RequestParam String username,
//            @RequestParam String password,
//            HttpSession session,
//            Model model) {
//
//        // ✅ Rule: username and password must be the same
//        if (username.equals(password)) {
//            session.setAttribute("loggedInUser", username);
//            return "redirect:/doctors"; // redirect to doctor list
//        } else {
//            model.addAttribute("error", "Username and password must be the same!");
//            return "login";
//        }
//    }
//
//    // Logout
//    @GetMapping("/logout")
//    public String logout(HttpSession session) {
//        session.invalidate();
//        return "redirect:/login";
//    }
//}

package com.nt.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class LoginController {

    // Show login page
    @GetMapping("/login")
    public String showLoginPage() {
        return "login"; // /WEB-INF/views/login.jsp
    }

    // Handle login form
    @PostMapping("/login")
    public String processLogin(
            @RequestParam String username,
            @RequestParam String password,
            @RequestParam String role,   // ✅ role added
            HttpSession session,
            Model model) {

        // ✅ Rule: username == password (for simplicity)
        if (username.equals(password)) {
            session.setAttribute("loggedInUser", username);
            session.setAttribute("role", role);

            // Redirect based on role
            switch (role.toLowerCase()) {
                case "doctor":
                    return "redirect:/doctors";
                case "patient":
                    return "redirect:/patients";
                case "appointment":
                    return "redirect:/appointments";
                default:
                    model.addAttribute("error", "Invalid role selected!");
                    return "login";
            }
        } else {
            model.addAttribute("error", "Username and password must be the same!");
            return "login";
        }
    }

    // Logout
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}

