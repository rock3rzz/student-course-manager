package com.netravati.college.student_course_manager.service;

public class StudentCourseView {

    private Long studentId;
    private String studentName;
    private String usn;
    private String courseCode;
    private String courseName;
    private String department;

    public StudentCourseView(Long studentId, String studentName, String usn,
                             String courseCode, String courseName, String department) {
        this.studentId = studentId;
        this.studentName = studentName;
        this.usn = usn;
        this.courseCode = courseCode;
        this.courseName = courseName;
        this.department = department;
    }

    public Long getStudentId() {
        return studentId;
    }

    public String getStudentName() {
        return studentName;
    }

    public String getUsn() {
        return usn;
    }

    public String getCourseCode() {
        return courseCode;
    }

    public String getCourseName() {
        return courseName;
    }

    public String getDepartment() {
        return department;
    }
}
