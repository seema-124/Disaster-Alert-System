package com.ips.controller;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.ips.daoimpl.VolunteerDaoImpl;
import com.ips.pojo.Volunteer;

@Controller
public class VolunteerLoginController {

    @Autowired
    private VolunteerDaoImpl daoImpl;
    
    @GetMapping("/volunteer_home")
    public String homePage() {
        return "volunteer_home";
    }

    @GetMapping("/volunteer_logout")
    public String logoutPage(HttpSession session, Model m) {
        session.invalidate();
        m.addAttribute("msg", "You have been logged out successfully!");
        return "volunteer_logout";
    }
    
    @GetMapping("/volunteer_login_reg")
    public String loginPage() {
        return "volunteer_login_reg";
    }

    @PostMapping("/addNewVolunteer")
    public String addNewVolunteer(
            @ModelAttribute Volunteer v,
            Model m) throws Exception {

        if (daoImpl.addNewVolunteer(v)) {
            m.addAttribute("success", "Volunteer Registered Successfully!");
        } else {
            m.addAttribute("msg", "Volunteer ID Already Exists!");
        }

        return "volunteer_login_reg";
    }

    @PostMapping("/checkVolunteerCredentials")
    public String checkVolunteerCredentials(Volunteer v, Model m, HttpServletRequest request) {

        Volunteer volunteer = daoImpl.checkVolunteerCredentials(v);

        if (volunteer != null) {
            HttpSession oldSession = request.getSession(false);
            if (oldSession != null) oldSession.invalidate();

            HttpSession session = request.getSession(true);
            session.setAttribute("volunteerid", v.getVolunteerId());
            m.addAttribute("msg", "Welcome " + volunteer.getName() + "!");
            return "volunteer_home";
        } else {
            m.addAttribute("msg", "Invalid Volunteer Credentials");
            return "volunteer_login_reg";
        }
    }
    
}
