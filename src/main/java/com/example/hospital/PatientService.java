package com.example.hospital;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class PatientService {

    @Autowired
    PatientRepo repo;

    public List<Patient> getAll(){
        return repo.findAll();
    }

    public void save(Patient p){
        repo.save(p);
    }

    public Patient getById(Long id){
        return repo.findById(id).orElse(null);
    }

    public List<Object[]> getPatientDoctor(){
        return repo.getPatientDoctor();
    }
}