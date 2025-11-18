<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Edit student – Student Course Manager</title>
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
            <div class="form-card">
                <div class="form-title-row">
                    <div class="form-title">Edit student</div>
                    <a href="<c:url value='/students'/>" class="btn btn-outline">Back to students</a>
                </div>

                <form action="<c:url value='/students/edit/${student.id}'/>" method="post">
                    <div class="form-grid">
                        <div class="form-field">
                            <label class="form-label">Name</label>
                            <input class="form-input" type="text" name="name" value="${student.name}">
                        </div>
                        <div class="form-field">
                            <label class="form-label">USN</label>
                            <input class="form-input" type="text" name="usn" value="${student.usn}">
                        </div>
                        <div class="form-field">
                            <label class="form-label">Email</label>
                            <input class="form-input" type="email" name="email" value="${student.email}">
                        </div>
                        <div class="form-field">
                            <label class="form-label">Hometown</label>
                            <input class="form-input" type="text" name="hometown" value="${student.hometown}">
                        </div>
                        <div class="form-field">
                            <label class="form-label">CGPA</label>
                            <input class="form-input" type="number" step="0.1" name="cgpa" value="${student.cgpa}">
                        </div>
                        <div class="form-field">
                            <label class="form-label">Course</label>
                            <select class="form-select" name="courseId">
                                <c:forEach var="course" items="${courses}">
                                    <option value="${course.id}" <c:if test="${course.id == student.course.id}">selected</c:if>>
                                        ${course.code} · ${course.name}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>

                    <div class="form-actions">
                        <button class="btn btn-primary" type="submit">Save changes</button>
                        <a href="<c:url value='/students'/>" class="btn btn-outline">Cancel</a>
                    </div>
                </form>
            </div>
        </div>
    </main>
</div>
</body>
</html>
