package com.ips.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.ips.dao.AdminDao;
import com.ips.daoimpl.AdminDaoImpl;
import com.ips.pojo.Admin;
import com.ips.pojo.HelpRequest;

@Controller
public class AdminLoginController {
	
	@Autowired
	private AdminDaoImpl daoimpl;
	
	@RequestMapping("/")
	public String indexPage() {
		return "index";
	}
	
	@RequestMapping("/index")
	public String indexPage1()
	{
		return "index";
	}
	
	@GetMapping("/a_logout")
    public String logoutPage() {
        return "a_logout"; 
    }
		
	@GetMapping("/a_login")
    public String loginPage() {
        return "a_login"; 
    }
		
	@RequestMapping(value = "/checkAdminCredentials", method=RequestMethod.POST)
	public String checkAdminCredentials(Admin a, Model m, HttpServletRequest request)
	{
	    Admin admin = daoimpl.checkAdminCredentials(a);
	    if (admin != null)
	    {
	        HttpSession oldsession = request.getSession(false);
	        if (oldsession != null) {
	            oldsession.invalidate();
	        }
	        HttpSession session = request.getSession(true);
	        session.setAttribute("adminid", a.getAdminid());
	        return "redirect:/a_home"; 
	    }
	    else
	    {
	        m.addAttribute("msg", "Invalid Admin Credential");
	        return "a_login";
	    }
	}
	
	@GetMapping("/approveNgo")
	public String approveNgo(@RequestParam("id") int id) {
	    daoimpl.approveNgo(id);
	    return "redirect:/manage_ngos";
	}
	
	@GetMapping("/a_home")
	public String dynamicAdminHome(Model m, HttpSession session) {
	    if (session.getAttribute("adminid") == null) {
	        return "redirect:/a_login";
	    }

	    // Dynamic counts for top cards
	    m.addAttribute("ngos", daoimpl.getNgoCount());
	    m.addAttribute("volunteersCount", daoimpl.getVolunteerCount());
	    m.addAttribute("requestsCount", daoimpl.getActiveRequestsCount());
	    
	    m.addAttribute("volunteers", daoimpl.getAllVolunteers()); 
	    
	    // Help requests for the table
	    List<HelpRequest> latestRequests = daoimpl.getAllHelpRequests();
	    m.addAttribute("latestRequests", latestRequests);
	    
	    return "a_home"; 
	}
    
    
    @GetMapping("/assignTask")
    public String showAssignPage(@RequestParam("id") Long requestId, Model m) {
        m.addAttribute("requestId", requestId);
        m.addAttribute("volunteers", daoimpl.getAllVolunteers()); // Get list for dropdown
        return "assign_volunteer"; 
    }

    @PostMapping("/processAssignment")
    public String processAssignment(@RequestParam("requestId") Long requestId, 
                                    @RequestParam("volunteerId") int volunteerId) {
        daoimpl.assignVolunteer(requestId, volunteerId);
        return "redirect:/a_home"; 
    }
    
    @GetMapping("/manage_ngos")
    public String manageNgos(Model m) {
        m.addAttribute("ngoList", daoimpl.getAllNgos());
        return "manage_ngos"; // This will open manage_ngos.jsp
    }

    @GetMapping("/manage_volunteers")
    public String manageVolunteers(Model m) {
        m.addAttribute("volunteerList", daoimpl.getAllVolunteersList());
        return "manage_volunteers"; // This will open manage_volunteers.jsp
    }

    @GetMapping("/deleteNgo")
    public String removeNgo(@RequestParam("id") String id) {
        daoimpl.deleteNgo(id);
        return "redirect:/manage_ngos";
    }
}
