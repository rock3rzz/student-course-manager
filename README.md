# Student Course Manager

This is a simple Spring Boot + JSP project where I chose **Students** and **Courses** as the two entities.  
Main idea: add students, list them, update them and also show which student belongs to which course using an inner join.

I tried to keep everything clean and easy to run so whoever checks this doesn’t have to debug my life choices (yes, you, I see you judging me rn)

---

## What this project is for

- You can **add a student** through a form  
- You can **see all students** in a table  
- You can **edit/update** a student  
- You can **see all courses**  
- There’s a **custom inner join view** that shows students based on the department of their course  
- Dashboard shows stats like number of students, number of courses, sample CGPA (don’t judge the value, everyone is good in their own way)

Basically the minimum required for the assignment but wrapped nicely.

---

## Entities (very straightforward)

### Course
- id  
- code  
- name  
- department  
- semester  
- credits  

### Student
- id  
- name  
- usn  
- email  
- hometown  
- cgpa  
- course (mapped to Course with a many-to-one)

There’s nothing wild here. One student = one course.

---

## How to run this thing (important)

This is the part professors care about so let’s make it painless.

### Requirements
- Java (17 works best)
- Maven
- A database (or you can just use H2 if you don’t want setup)

### Steps
```bash
git clone https://github.com/rock3zz/student-course-manager.git
cd student-course-manager
mvn spring-boot:run
