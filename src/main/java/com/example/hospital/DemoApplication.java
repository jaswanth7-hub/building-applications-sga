package com.example.hospital;

import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;

@SpringBootApplication
public class DemoApplication {

	public static void main(String[] args) {
		SpringApplication.run(DemoApplication.class, args);
	}

	@Bean
	CommandLineRunner init(PatientRepo repo, DoctorRepo dRepo){
		return args -> {

			Doctor d1 = dRepo.save(new Doctor(null,"Dr. Reddy"));
			Doctor d2 = dRepo.save(new Doctor(null,"Dr. Sharma"));
			Doctor d3 = dRepo.save(new Doctor(null,"Dr. Mehta"));

			repo.save(new Patient(null,"Amit","Fever",d1));
			repo.save(new Patient(null,"Sneha","Cold",d2));
			repo.save(new Patient(null,"Ravi","Diabetes",d3));
			repo.save(new Patient(null,"Pooja","Asthma",d1));
			repo.save(new Patient(null,"Kiran","Flu",d2));
		};
	}
}