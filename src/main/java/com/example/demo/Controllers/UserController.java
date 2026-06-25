package com.example.demo.Controllers;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.demo.Entity.Users;
import com.example.demo.Servicefiles.UserService;


@Controller
public class UserController {

    @Autowired
    UserService u1;

    @GetMapping("/")
    public String loginPage() {
        return "Login";
    }

    @GetMapping("/RegistrationFile")
    public String registrationPage() {
        return "RegistrationFile";
    }

    @PostMapping("/register")
    public String register(Users user, Model model) {
        u1.Register(user);
        model.addAttribute("msg", "Registration Successful!");
        return "Login";
    }

    @PostMapping("/Logindata")
    public String loginData(@RequestParam("us") String username,@RequestParam("ps") String password,Model model,HttpSession session)
    {
        Users user = u1.Login(username, password);
        if (user != null)
        
      
        {
            session.setAttribute("loggedUser", user);
            return "Home";
        } 
        else 
        {
            model.addAttribute("msg", "Invalid Username or Password");
            return "Login";
        }
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }
}