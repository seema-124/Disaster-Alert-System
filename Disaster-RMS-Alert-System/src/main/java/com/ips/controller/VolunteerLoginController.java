package com.ips.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.ips.daoimpl.VolunteerDaoImpl;
import com.ips.pojo.HelpRequest;
import com.ips.pojo.Volunteer;

@Controller
public class VolunteerLoginController {

    @Autowired
    private VolunteerDaoImpl daoImpl;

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
            HttpSession session = request.getSession(true);
            // Poora object session mein save karein taaki JSP par access ho sake
            session.setAttribute("volunteer", volunteer); 
            return "redirect:/volunteer_home"; // Redirect use karein taaki data reload ho
        } else {
            m.addAttribute("msg", "Invalid Volunteer Credentials");
            return "volunteer_login_reg";
        }
    }
    
    @PostMapping("/updateTaskStatus")
    public String updateTaskStatus(@RequestParam("requestId") Long requestId, 
                                   @RequestParam("status") String status, 
                                   Model m) {
        if (daoImpl.updateTaskStatus(requestId, status)) {
            m.addAttribute("success", "Status updated successfully!");
        } else {
            m.addAttribute("error", "Failed to update status.");
        }
        return "redirect:/volunteer_home";
    }

    @GetMapping("/volunteer_home")
    public String homePage(HttpSession session, Model m) {
        // 1. Get the logged-in volunteer from the session
        Volunteer v = (Volunteer) session.getAttribute("volunteer");
        
        // 2. Safety check: If session expired, send back to login
        if (v == null) {
            return "redirect:/volunteer_login_reg";
        }

        // 3. Fetch tasks specifically assigned to this volunteer's ID
        List<HelpRequest> taskList = daoImpl.getTasksForVolunteer(v.getVolunteerId());
        
        // 4. Add data to the Model so JSP can see it
        m.addAttribute("volunteer", v); 
        m.addAttribute("taskList", taskList); 
        
        return "volunteer_home";
    }
    
}
