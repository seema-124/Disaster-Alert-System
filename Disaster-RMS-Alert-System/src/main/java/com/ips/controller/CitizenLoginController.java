package com.ips.controller;

import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.UUID;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import com.ips.daoimpl.CitizenDaoImpl;
import com.ips.daoimpl.HelpRequestDaoImpl;
import com.ips.daoimpl.SafeCitizenDaoImpl;
import com.ips.pojo.Citizen;
import com.ips.pojo.HelpRequest;
import com.ips.pojo.SafeCitizen;
import com.ips.service.AlertService;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;


@Controller
public class CitizenLoginController {

    @Autowired
    private CitizenDaoImpl daoimpl;
    
    @Autowired
    private SafeCitizenDaoImpl safeCitizenDaoImple;
    
    @Autowired
    private HelpRequestDaoImpl helpRequestDaoImpl;
    
    @Autowired
    private AlertService alertService;
    
    @GetMapping("/citizen_home")
    public String homePage() {
        return "citizen_home";
    }

    @GetMapping("/citizen_logout")
    public String logoutPage(HttpSession session, Model m) {
        session.invalidate();
        m.addAttribute("msg", "You have been logged out successfully!");
        return "citizen_logout";
    }

    @GetMapping("/citizen_reg_login")
    public String loginPage() {
        return "citizen_reg_login";
    }

    @PostMapping("/addNewCitizen")
    public String addNewCitizen(
            @ModelAttribute Citizen c,
            Model m) throws Exception {

        if (daoimpl.addNewCitizen(c)) {
            m.addAttribute("success", "Member Registered Successfully!");
        } else {
            m.addAttribute("msg", "Member Could Not Be Registered / Already Exists");
        }

        return "citizen_reg_login"; 
    }

    @PostMapping("/checkCitizenCredentials")
    public String checkCitizenCredentials(Citizen c, Model m, HttpServletRequest request) {

        Citizen citizen = daoimpl.checkCitizenCredentials(c);

        if (citizen != null) {
            HttpSession oldSession = request.getSession(false);
            if (oldSession != null) oldSession.invalidate();

            HttpSession session = request.getSession(true);
            session.setAttribute("citizen", citizen);
//          m.addAttribute("msg", "Welcome " + citizen.getName() + "!");
            return "citizen_home";
        } 
        else {
            m.addAttribute("msg", "Invalid Citizen Credentials");
            return "citizen_reg_login";
        }
    }
    
    private static final String UPLOAD_DIR = "C:/disaster_management_uploads/";
    
    @InitBinder
    public void initBinder(WebDataBinder binder) {
        // Exclude the file field name from automatic binding
        binder.setDisallowedFields("uploadImage");
    }
    
    @PostMapping("/helpRequest")
    public String submitHelpRequest(
            @ModelAttribute HelpRequest request, 
            @RequestParam(value = "uploadImage", required = false) MultipartFile file, 
            Model m) {
        
        if (file != null && !file.isEmpty()) { 
            try {           
                Files.createDirectories(Paths.get(UPLOAD_DIR));
                
                String uniqueFileName = UUID.randomUUID().toString() + "_" + file.getOriginalFilename();
                Path filePath = Paths.get(UPLOAD_DIR, uniqueFileName);
                
                file.transferTo(filePath.toFile());
                
                request.setUploadImage("/uploads/images/" + uniqueFileName); 

            } catch (Exception e) {
                System.err.println("File upload error: " + e.getMessage());
                request.setUploadImage(null); 
            }
        } else {
            request.setUploadImage(null);
        }
        
        if (helpRequestDaoImpl.saveHelpRequest(request)) {
            m.addAttribute("success", "Your help request has been submitted successfully! Help is on the way.");
        } else {
            m.addAttribute("msg", "Error: Could not submit the help request. Please try again.");
        }

        return "citizen_home"; 
    }
    
    @PostMapping("/safeCitizen")
    public String submitSafeCitizen(
    		@ModelAttribute  SafeCitizen safe,
    		Model m) {
    	
    	if (safeCitizenDaoImple.saveSafeCitizen(safe)) {
            m.addAttribute("success", "Safe citizen details has been submitted successfully!");
        } else {
            m.addAttribute("msg", "Error: Could not submit the details. Please try again.");
        }
        
        return "citizen_home";
    }    
    
    @PostMapping("/nearbyAlerts")
    public String getNearbyAlerts(
            @RequestParam("latitude") double lat,
            @RequestParam("longitude") double lon,
            Model model) {

        // Get alerts within 5 km
        model.addAttribute("alerts", alertService.getNearbyAlerts(lat, lon, 5));

        return "citizen_home"; // JSP page
    }

    
}
