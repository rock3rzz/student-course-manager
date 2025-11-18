<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Students – Student Course Manager</title>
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
                <li><a class="app-nav-link active" href="<c:url value='/students'/>">Students</a></li>
                <li><a class="app-nav-link" href="<c:url value='/courses'/>">Courses</a></li>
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
                <h1 class="page-title">Students enrolled</h1>
                <p class="page-subtitle">
                    Uses the student entity with many to one mapping to course.
                </p>
            </div>

            <div class="table-card">
                <div class="table-title-row">
                    <div>
                        <div class="table-title">All students</div>
                        <div class="table-subtitle">
                            Editing a row here keeps the join view in sync.
                        </div>
                    </div>
                    <a href="<c:url value='/students/add'/>" class="btn btn-primary">Add student</a>
                </div>

                <table class="table">
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>USN</th>
                        <th>Email</th>
                        <th>Hometown</th>
                        <th>CGPA</th>
                        <th>Course</th>
                        <th>Action</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="student" items="${students}">
                        <tr>
                            <td>${student.id}</td>
                            <td>${student.name}</td>
                            <td>${student.usn}</td>
                            <td>${student.email}</td>
                            <td>${student.hometown}</td>
                            <td>${student.cgpa}</td>
                            <td>${student.course.name}</td>
                            <td>
                                <a href="<c:url value='/students/edit/${student.id}'/>" class="btn btn-outline" style="padding:3px 10px;font-size:12px;">Edit</a>
                            </td>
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
