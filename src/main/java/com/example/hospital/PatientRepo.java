package com.example.hospital;

import org.springframework.data.jpa.repository.*;
import java.util.List;

public interface PatientRepo extends JpaRepository<Patient, Long> {

    @Query("SELECT p.name, d.name FROM Patient p JOIN p.doctor d")
    List<Object[]> getPatientDoctor();
}