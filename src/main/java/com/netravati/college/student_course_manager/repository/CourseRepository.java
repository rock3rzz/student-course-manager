package com.netravati.college.student_course_manager.repository;

import com.netravati.college.student_course_manager.entity.Course;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CourseRepository extends JpaRepository<Course, Long> {

}
