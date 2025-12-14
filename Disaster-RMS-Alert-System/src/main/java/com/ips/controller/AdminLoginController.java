package com.ips.controller;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.ips.daoimpl.AdminDaoImpl;
import com.ips.pojo.Admin;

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
	
	@GetMapping("/a_home")
    public String homePage() {
        return "a_home"; 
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
		Admin admin= daoimpl.checkAdminCredentials(a);
		if(admin!=null)
		{
			HttpSession oldsession = request.getSession(false);
			if (oldsession != null) {
				oldsession.invalidate();
			}
			HttpSession session = request.getSession(true);
			session.setAttribute("adminid", a.getAdminid());
			m.addAttribute("msg","Welcome Admin Disaster Aid");
			return "a_home";
		}
		else
		{
			m.addAttribute("msg","Invalid Admin Credential");
			return "a_login";
		}
	}
}
