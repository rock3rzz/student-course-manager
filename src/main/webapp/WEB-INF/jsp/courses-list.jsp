<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Courses – Student Course Manager</title>
    <link rel="stylesheet" href="<c:url value='/css/main.css'/>">
</head>
<body>
<div class="app-shell">
    <div class="app-sidebar">
        <div>
            <div class="app-brand">
                <div class="app-brand-circle">N</div>
                <div>
                    <div class="app-brand-text-title">NIT Hubli</div>
                    <div class="app-brand-text-sub">Student console</div>
                </div>
            </div>

            <div class="app-sidebar-section-label">Dashboard</div>
            <ul class="app-nav">
                <li><a class="app-nav-link" href="<c:url value='/'/>">Overview</a></li>
            </ul>

            <div class="app-sidebar-section-label">Records</div>
            <ul class="app-nav">
                <li><a class="app-nav-link" href="<c:url value='/students'/>">Students</a></li>
                <li><a class="app-nav-link active" href="<c:url value='/courses'/>">Courses</a></li>
                <li><a class="app-nav-link" href="<c:url value='/students/by-department'/>">Students by department</a></li>
            </ul>
        </div>

        <div class="app-sidebar-footer">
            Logged in as Academic Co-ordinator
        </div>
    </div>

    <main class="app-main">
        <div class="app-main-inner">
            <div class="page-header">
                <h1 class="page-title">Courses at NIT Hubli</h1>
                <p class="page-subtitle">
                    Course table backed by a JPA course entity. Mapping stays consistent for semester and department.
                </p>
            </div>

            <div class="table-card">
                <div class="table-title-row">
                    <div>
                        <div class="table-title">All courses</div>
                        <div class="table-subtitle">
                            Seeded using CommandLineRunner so the mapping is stable for demos.
                        </div>
                    </div>
                    <a href="<c:url value='/'/>" class="btn btn-outline">Back to overview</a>
                </div>

                <table class="table">
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Code</th>
                        <th>Name</th>
                        <th>Department</th>
                        <th>Semester</th>
                        <th>Credits</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="course" items="${courses}">
                        <tr>
                            <td>${course.id}</td>
                            <td><span class="tag">${course.code}</span></td>
                            <td>${course.name}</td>
                            <td>${course.department}</td>
                            <td>${course.semester}</td>
                            <td>${course.credits}</td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </main>
</div>
</body>
</html>
