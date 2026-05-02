package com.example.hospital;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class PatientController {

    @Autowired
    PatientService service;

    @Autowired
    DoctorRepo doctorRepo;

    @GetMapping("/")
    public String home(Model model){
        model.addAttribute("patients", service.getAll());
        model.addAttribute("doctors", doctorRepo.findAll());
        return "home";
    }

    @PostMapping("/add")
    public String add(@ModelAttribute Patient p){
        service.save(p);
        return "redirect:/";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Long id, Model model){
        model.addAttribute("patient", service.getById(id));
        model.addAttribute("doctors", doctorRepo.findAll());
        return "edit";
    }

    @PostMapping("/update")
    public String update(@ModelAttribute Patient p){
        service.save(p);
        return "redirect:/";
    }

    @GetMapping("/report")
    @ResponseBody
    public String report(){
        StringBuilder sb = new StringBuilder();
        service.getPatientDoctor().forEach(r -> {
            sb.append(r[0]).append(" - ").append(r[1]).append("<br>");
        });
        return sb.toString();
    }
}