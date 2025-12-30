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

import com.ips.daoimpl.NgoDaoImpl;
import com.ips.pojo.HelpRequest;
import com.ips.pojo.Ngo;
import com.ips.pojo.Volunteer;

@Controller
public class NgoLoginController {

	@Autowired
	private NgoDaoImpl daoImpl;
	
	@GetMapping("/ngo_logout")
    public String logoutPage(HttpSession session, Model m) {
        session.invalidate();
        m.addAttribute("msg", "You have been logged out successfully!");
        return "ngo_logout";
    }

    @GetMapping("/ngo_login_reg")
    public String loginPage() {
        return "ngo_login_reg";
    }
    
    @PostMapping("/addNewNgo")
    public String addNewNgo(
            @ModelAttribute Ngo n,
            Model m) throws Exception {

        if (daoImpl.addNewNgo(n)) {
            m.addAttribute("success", "Ngo Registered Successfully!");
        } else {
            m.addAttribute("msg", "Ngo Could Not Be Registered / Already Exists");
        }

        return "ngo_login_reg"; 
    }
    
    @PostMapping("/checkNgoCredentials")
    public String checkNgoCredentials(Ngo n, Model m, HttpServletRequest request) {
        Ngo ngo = daoImpl.checkNgoCredentials(n);

        if (ngo != null) {
        	
            if (!"APPROVED".equals(ngo.getStatus())) {
                m.addAttribute("msg", "Your NGO is not yet approved by Admin.");
                return "ngo_login_reg";
            }
            
            HttpSession oldSession = request.getSession(false);
            if (oldSession != null) oldSession.invalidate();
            HttpSession session = request.getSession(true);
            session.setAttribute("ngo", ngo);
            return "redirect:/ngo_home";
        } else {
            m.addAttribute("msg", "Invalid Ngo Credentials");
            return "ngo_login_reg";
        }
    }
    
    @GetMapping("/ngo_home")
    public String homePage(HttpSession session, Model m) {
        Ngo ngo = (Ngo) session.getAttribute("ngo");
        if (ngo == null) {
            return "redirect:/ngo_login_reg";
        }

        List<HelpRequest> pendingRequests = daoImpl.getAllPendingRequests();
        
        
        List<Volunteer> volunteerList = daoImpl.getAllVolunteers();

        m.addAttribute("ngo", ngo);
        m.addAttribute("requests", pendingRequests);
        m.addAttribute("volunteers", volunteerList);
        
        return "ngo_home";
    }
    
    @PostMapping("/assignVolunteer")
    public String assignVolunteer(@RequestParam("requestId") long requestId, 
                                  @RequestParam("vId") int volunteerId, 
                                  Model m) {
        daoImpl.assignTask(requestId, volunteerId);
        m.addAttribute("successMsg", "Volunteer Assigned Successfully!");
        return "redirect:/ngo_home";
    }
    @GetMapping("/ngo_active_requests")
    public String activeReq(HttpSession session, Model m) {
        m.addAttribute("mode", "active"); // Ye JSP ko batayega ki Active Requests dikhani hai
        m.addAttribute("activeRequests", daoImpl.getAllAssignedTasks());
        return "ngo_home";
    }

    @GetMapping("/ngo_volunteers")
    public String volList(HttpSession session, Model m) {
        m.addAttribute("mode", "volunteers");
        m.addAttribute("volunteers", daoImpl.getAllVolunteers());
        return "ngo_home";
    }
}
