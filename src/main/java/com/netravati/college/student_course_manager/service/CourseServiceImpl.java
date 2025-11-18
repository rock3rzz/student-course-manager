package com.netravati.college.student_course_manager.service;

import com.netravati.college.student_course_manager.entity.Course;
import com.netravati.college.student_course_manager.repository.CourseRepository;
import jakarta.persistence.EntityNotFoundException;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class CourseServiceImpl implements CourseService {

    private final CourseRepository courseRepository;

    public CourseServiceImpl(CourseRepository courseRepository) {
        this.courseRepository = courseRepository;
    }

    @Override
    public List<Course> getAllCourses() {
        return courseRepository.findAll();
    }

    @Override
    public Course getCourseById(Long id) {
        return courseRepository.findById(id)
                .orElseThrow(() -> new EntityNotFoundException("Course not found with id " + id));
    }

    @Override
    @Transactional
    public Course saveCourse(Course course) {
        try {
            return courseRepository.save(course);
        } catch (DataIntegrityViolationException ex) {
            System.out.println("Integrity error while saving course: " + ex.getMessage());
            throw ex;
        }
    }

    @Override
    @Transactional
    public Course updateCourse(Long id, Course updatedCourse) {
        Course existing = getCourseById(id);
        existing.setName(updatedCourse.getName());
        existing.setCode(updatedCourse.getCode());
        existing.setCredits(updatedCourse.getCredits());
        existing.setSemester(updatedCourse.getSemester());
        existing.setDepartment(updatedCourse.getDepartment());
        return saveCourse(existing);
    }
}
