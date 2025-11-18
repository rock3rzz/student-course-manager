package com.netravati.college.student_course_manager.service;

import com.netravati.college.student_course_manager.entity.Student;

import java.util.List;

public interface StudentService {

    List<Student> getAllStudents();

    Student getStudentById(Long id);

    Student saveStudent(Student student);

    void deleteStudent(Long id);

    // used for the students-by-department page
    List<Student> getStudentsWithCourseByDepartment(String department);
}
