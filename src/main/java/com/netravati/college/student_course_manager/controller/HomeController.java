package com.netravati.college.student_course_manager.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    @GetMapping("/")
    public String home() {
        return "index";   // loads /WEB-INF/jsp/index.jsp
    }
}
