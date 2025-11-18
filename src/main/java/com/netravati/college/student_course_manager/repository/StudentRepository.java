package com.netravati.college.student_course_manager.repository;

import com.netravati.college.student_course_manager.entity.Student;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface StudentRepository extends JpaRepository<Student, Long> {

    List<Student> findByHometown(String hometown);

    // this is what we use for “students by department”
    List<Student> findByCourse_DepartmentIgnoreCase(String department);
}
