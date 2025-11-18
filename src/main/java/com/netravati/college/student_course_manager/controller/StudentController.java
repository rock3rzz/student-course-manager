package com.netravati.college.student_course_manager.controller;

import com.netravati.college.student_course_manager.entity.Course;
import com.netravati.college.student_course_manager.entity.Student;
import com.netravati.college.student_course_manager.service.CourseService;
import com.netravati.college.student_course_manager.service.StudentService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/students")
public class StudentController {

    private final StudentService studentService;
    private final CourseService courseService;

    public StudentController(StudentService studentService,
                             CourseService courseService) {
        this.studentService = studentService;
        this.courseService = courseService;
    }

    // LIST ALL STUDENTS
    @GetMapping
    public String listStudents(Model model) {
        model.addAttribute("students", studentService.getAllStudents());
        return "students-list";
    }

    // SHOW ADD FORM
    @GetMapping("/add")
    public String showAddForm(Model model) {
        model.addAttribute("student", new Student());
        model.addAttribute("courses", courseService.getAllCourses());
        return "student-add";
    }

    // SAVE NEW STUDENT
    @PostMapping("/add")
    public String saveNewStudent(@ModelAttribute("student") Student student,
                                 @RequestParam("courseId") Long courseId) {
        student.setCourse(courseService.getCourseById(courseId));
        studentService.saveStudent(student);
        return "redirect:/students";
    }

    // SHOW EDIT FORM
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable("id") Long id, Model model) {
        Student existing = studentService.getStudentById(id);
        model.addAttribute("student", existing);
        model.addAttribute("courses", courseService.getAllCourses());
        return "student-edit";
    }

    // UPDATE STUDENT
    @PostMapping("/edit/{id}")
    public String updateStudent(@PathVariable("id") Long id,
                                @ModelAttribute("student") Student student,
                                @RequestParam("courseId") Long courseId) {
        student.setId(id);
        student.setCourse(courseService.getCourseById(courseId));
        studentService.saveStudent(student);
        return "redirect:/students";
    }

    // STUDENTS BY DEPARTMENT VIEW
    @GetMapping("/by-department")
    public String studentsByDepartment(
            @RequestParam(value = "department", required = false) String department,
            Model model) {

        List<Course> allCourses = courseService.getAllCourses();

        List<String> departments = allCourses.stream()
                .map(Course::getDepartment)
                .distinct()
                .sorted()
                .collect(Collectors.toList());

        model.addAttribute("departments", departments);

        if (department == null || department.isBlank()) {
            if (!departments.isEmpty()) {
                department = departments.get(0);
            }
        }

        if (department != null && !department.isBlank()) {
            List<Student> students =
                    studentService.getStudentsWithCourseByDepartment(department);
            model.addAttribute("students", students);
            model.addAttribute("selectedDepartment", department);
        }

        return "students-department";
    }
}
