package com.netravati.college.student_course_manager.service;

import com.netravati.college.student_course_manager.entity.Course;

import java.util.List;

public interface CourseService {

    List<Course> getAllCourses();

    Course getCourseById(Long id);

    Course saveCourse(Course course);

    Course updateCourse(Long id, Course updatedCourse);
}
