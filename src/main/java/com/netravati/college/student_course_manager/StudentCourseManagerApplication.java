package com.netravati.college.student_course_manager;

import com.netravati.college.student_course_manager.entity.Course;
import com.netravati.college.student_course_manager.entity.Student;
import com.netravati.college.student_course_manager.repository.CourseRepository;
import com.netravati.college.student_course_manager.repository.StudentRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;

@SpringBootApplication
public class StudentCourseManagerApplication {

    public static void main(String[] args) {
        SpringApplication.run(StudentCourseManagerApplication.class, args);
    }

    @Bean
    public CommandLineRunner dataLoader(CourseRepository courseRepository,
                                        StudentRepository studentRepository) {
        return args -> {

            if (courseRepository.count() == 0) {

                Course c1 = new Course();
                c1.setCode("CS101");
                c1.setName("Java Fullstack - Weekend Batch");
                c1.setDepartment("CSE");
                c1.setSemester(3);
                c1.setCredits(4);

                Course c2 = new Course();
                c2.setCode("CS102");
                c2.setName("Data Structures with C");
                c2.setDepartment("CSE");
                c2.setSemester(3);
                c2.setCredits(4);

                Course c3 = new Course();
                c3.setCode("IS201");
                c3.setName("Database Systems");
                c3.setDepartment("ISE");
                c3.setSemester(4);
                c3.setCredits(3);

                Course c4 = new Course();
                c4.setCode("CS202");
                c4.setName("Operating Systems");
                c4.setDepartment("CSE");
                c4.setSemester(4);
                c4.setCredits(3);

                Course c5 = new Course();
                c5.setCode("AI301");
                c5.setName("Introduction to AI");
                c5.setDepartment("CSE");
                c5.setSemester(5);
                c5.setCredits(3);

                courseRepository.save(c1);
                courseRepository.save(c2);
                courseRepository.save(c3);
                courseRepository.save(c4);
                courseRepository.save(c5);

                Student s1 = new Student();
                s1.setName("Kavya Hegde");
                s1.setUsn("NIT23CS001");
                s1.setEmail("kavya.hegde@nit.ac.in");
                s1.setHometown("Hubballi");
                s1.setCgpa(8.7);
                s1.setCourse(c1);

                Student s2 = new Student();
                s2.setName("Pradeep Patil");
                s2.setUsn("NIT23CS002");
                s2.setEmail("pradeep.patil@nit.ac.in");
                s2.setHometown("Dharwad");
                s2.setCgpa(8.1);
                s2.setCourse(c1);

                Student s3 = new Student();
                s3.setName("Anusha Kulkarni");
                s3.setUsn("NIT23CS003");
                s3.setEmail("anusha.kulkarni@nit.ac.in");
                s3.setHometown("Sirsi");
                s3.setCgpa(9.0);
                s3.setCourse(c2);

                Student s4 = new Student();
                s4.setName("Mallikarjun Hiremath");
                s4.setUsn("NIT23CS004");
                s4.setEmail("mallikarjun.hiremath@nit.ac.in");
                s4.setHometown("Belagavi");
                s4.setCgpa(7.9);
                s4.setCourse(c2);

                Student s5 = new Student();
                s5.setName("Spoorthi Desai");
                s5.setUsn("NIT23IS005");
                s5.setEmail("spoorthi.desai@nit.ac.in");
                s5.setHometown("Mangaluru");
                s5.setCgpa(8.4);
                s5.setCourse(c3);

                Student s6 = new Student();
                s6.setName("Raghavendra Joshi");
                s6.setUsn("NIT23IS006");
                s6.setEmail("raghavendra.joshi@nit.ac.in");
                s6.setHometown("Shivamogga");
                s6.setCgpa(7.8);
                s6.setCourse(c3);

                Student s7 = new Student();
                s7.setName("Pooja Naik");
                s7.setUsn("NIT23CS007");
                s7.setEmail("pooja.naik@nit.ac.in");
                s7.setHometown("Karwar");
                s7.setCgpa(8.9);
                s7.setCourse(c4);

                Student s8 = new Student();
                s8.setName("Shashank Kulkarni");
                s8.setUsn("NIT23CS008");
                s8.setEmail("shashank.kulkarni@nit.ac.in");
                s8.setHometown("Udupi");
                s8.setCgpa(8.2);
                s8.setCourse(c4);

                Student s9 = new Student();
                s9.setName("Sindhu Joshi");
                s9.setUsn("NIT23CS009");
                s9.setEmail("sindhu.joshi@nit.ac.in");
                s9.setHometown("Moodbidri");
                s9.setCgpa(9.1);
                s9.setCourse(c5);

                Student s10 = new Student();
                s10.setName("Vinayak Desai");
                s10.setUsn("NIT23CS010");
                s10.setEmail("vinayak.desai@nit.ac.in");
                s10.setHometown("Kalaburagi");
                s10.setCgpa(7.6);
                s10.setCourse(c5);

                studentRepository.save(s1);
                studentRepository.save(s2);
                studentRepository.save(s3);
                studentRepository.save(s4);
                studentRepository.save(s5);
                studentRepository.save(s6);
                studentRepository.save(s7);
                studentRepository.save(s8);
                studentRepository.save(s9);
                studentRepository.save(s10);
            }
        };
    }
}
