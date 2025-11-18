package com.netravati.college.student_course_manager.entity;

import jakarta.persistence.*;

@Entity
public class Student {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String name;

    @Column(nullable = false, unique = true)
    private String usn;

    @Column(nullable = false, unique = true)
    private String email;

    private String hometown;

    private double cgpa;

    @ManyToOne
    @JoinColumn(name = "course_id", nullable = false)
    private Course course;

    public Student() {}

    public Long getId() { return id; }

    public void setId(Long id) { this.id = id; }

    public String getName() { return name; }

    public void setName(String name) { this.name = name; }

    public String getUsn() { return usn; }

    public void setUsn(String usn) { this.usn = usn; }

    public String getEmail() { return email; }

    public void setEmail(String email) { this.email = email; }

    public String getHometown() { return hometown; }

    public void setHometown(String hometown) { this.hometown = hometown; }

    public double getCgpa() { return cgpa; }

    public void setCgpa(double cgpa) { this.cgpa = cgpa; }

    public Course getCourse() { return course; }

    public void setCourse(Course course) { this.course = course; }
}
