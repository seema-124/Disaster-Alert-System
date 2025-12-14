package com.ips.controller;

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
import com.ips.pojo.Ngo;

@Controller
public class NgoLoginController {

	@Autowired
	private NgoDaoImpl daoImpl;
	
	@GetMapping("/ngo_home")
	public String homePage() {
		return "ngo_home";
	}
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
            m.addAttribute("success", "Member Registered Successfully!");
        } else {
            m.addAttribute("msg", "Member Could Not Be Registered / Already Exists");
        }

        return "ngo_login_reg"; 
    }
    
    @PostMapping("/checkNgoCredentials")
    public String checkNgoCredentials(Ngo n, Model m, HttpServletRequest request) {

        Ngo ngo = daoImpl.checkNgoCredentials(n);

        if (ngo != null) {
            HttpSession oldSession = request.getSession(false);
            if (oldSession != null) oldSession.invalidate();

            HttpSession session = request.getSession(true);
            session.setAttribute("email", n.getEmail());
            m.addAttribute("msg", "Welcome " + ngo.getName() + "!");
            return "ngo_home";
        } else {
            m.addAttribute("msg", "Invalid Ngo Credentials");
            return "ngo_login_reg";
        }
    }
}
