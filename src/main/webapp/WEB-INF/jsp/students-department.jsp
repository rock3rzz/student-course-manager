<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Students by department – Student Course Manager</title>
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
                <li><a class="app-nav-link" href="<c:url value='/courses'/>">Courses</a></li>
                <li><a class="app-nav-link active" href="<c:url value='/students/by-department'/>">Students by department</a></li>
            </ul>
        </div>

        <div class="app-sidebar-footer">
            Logged in as Academic Co-ordinator
        </div>
    </div>

    <main class="app-main">
        <div class="app-main-inner">
            <div class="page-header">
                <h1 class="page-title">Students by department</h1>
                <p class="page-subtitle">
                    Filter students using the department stored on their course.
                </p>
            </div>

            <div class="form-card">
                <div class="form-title-row">
                    <div class="form-title">Filter</div>
                    <a href="<c:url value='/students'/>" class="btn btn-outline">Back to students</a>
                </div>

                <form action="<c:url value='/students/by-department'/>" method="get">
                    <div class="form-grid">
                        <div class="form-field">
                            <label class="form-label">Department</label>
                            <select class="form-select" name="department">
                                <option value="CSE" ${selectedDepartment == 'CSE' ? 'selected' : ''}>CSE</option>
                                <option value="ISE" ${selectedDepartment == 'ISE' ? 'selected' : ''}>ISE</option>
                            </select>
                        </div>
                        <div class="form-field" style="align-self:flex-end;">
                            <button class="btn btn-primary" type="submit">Search</button>
                        </div>
                    </div>
                </form>

                <c:choose>
                    <c:when test="${empty students}">
                        <div class="empty-state">No students found for this department.</div>
                    </c:when>
                    <c:otherwise>
                        <div class="table-card" style="margin-top:16px; box-shadow:none; padding:0;">
                            <table class="table">
                                <thead>
                                <tr>
                                    <th>Student</th>
                                    <th>USN</th>
                                    <th>Course code</th>
                                    <th>Course name</th>
                                    <th>Department</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="student" items="${students}">
                                    <tr>
                                        <td>${student.name}</td>
                                        <td>${student.usn}</td>
                                        <td><span class="tag">${student.course.code}</span></td>
                                        <td>${student.course.name}</td>
                                        <td>${student.course.department}</td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </main>
</div>
</body>
</html>
