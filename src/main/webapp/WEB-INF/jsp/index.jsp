<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Course Manager</title>
    <link rel="stylesheet" href="<c:url value='/css/main.css'/>">
</head>
<body>
<div class="app-shell">

    <!-- SIDEBAR -->
    <aside class="app-sidebar">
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
                <li><a class="app-nav-link active" href="<c:url value='/'/>">Overview</a></li>
            </ul>

            <div class="app-sidebar-section-label">Records</div>
            <ul class="app-nav">
                <li><a class="app-nav-link" href="<c:url value='/students'/>">Students</a></li>
                <li><a class="app-nav-link" href="<c:url value='/courses'/>">Courses</a></li>
                <li><a class="app-nav-link" href="<c:url value='/students/by-department'/>">Students by department</a></li>
            </ul>
        </div>

        <div class="app-sidebar-footer">
            Logged in as Academic Co-ordinator
        </div>
    </aside>

    <!-- MAIN AREA -->
    <main class="app-main">
        <div class="app-main-inner">

            <!-- PAGE HEADER -->
            <div class="page-header">
                <h1 class="page-title">Student Course Manager</h1>
                <p class="page-subtitle">
                    Single console for student records, courses and department mapping.
                </p>
            </div>

            <!-- PRIMARY ACTIONS -->
            <div class="header-actions">
                <a href="<c:url value='/students/add'/>" class="btn btn-primary">Add student</a>
                <a href="<c:url value='/students'/>" class="btn btn-outline">Open students table</a>
            </div>

            <!-- TOP METRIC STRIP (3 BIG CARDS) -->
            <div class="metrics-row">
                <div class="metric-block">
                    <div class="metric-label">Students</div>
                    <div class="metric-value">10</div>
                    <div class="metric-note">
                        Entries in current dataset.
                    </div>
                    <div class="metric-chip">Managed with student entity</div>
                </div>

                <div class="metric-block">
                    <div class="metric-label">Courses</div>
                    <div class="metric-value">5</div>
                    <div class="metric-note">
                        Mapped to CSE and ISE departments.
                    </div>
                    <div class="metric-chip">JPA many-to-one mapping</div>
                </div>

                <div class="metric-block">
                    <div class="metric-label">Average CGPA</div>
                    <div class="metric-value">8.3</div>
                    <div class="metric-note">
                        Sample value from current students.
                    </div>
                </div>
            </div>

            <!-- BOTTOM GRID: QUICK ACTIONS + CALENDAR -->
            <div class="dashboard-grid">

                <!-- LEFT CARD: QUICK ACTIONS -->
                <section class="card">
                    <div class="quicklist-title">Quick actions</div>
                    <div class="quicklist-description">
                        Use these when you walk someone through the console in lab or viva.
                    </div>

                    <ul class="quicklist-ul">
                        <li>
                            <strong>Open the students list</strong> and edit a row to show how the join view stays in sync.
                        </li>
                        <li>
                            <strong>Check the courses table</strong> and point out how semester and department stay consistent.
                        </li>
                        <li>
                            <strong>Use the department filter view</strong> to show an inner join between students and courses.
                        </li>
                    </ul>
                </section>

                <!-- RIGHT CARD: ACADEMIC SNAPSHOT CALENDAR -->
                <section class="card">
                    <div class="calendar-title-row">
                        <div class="calendar-title">Academic snapshot</div>
                        <div class="calendar-subtitle">
                            Use these dates as prompts when planning labs, assessments or project check-ins.
                        </div>
                    </div>

                    <table class="calendar-table">
                        <thead>
                        <tr>
                            <th>Mon</th>
                            <th>Tue</th>
                            <th>Wed</th>
                            <th>Thu</th>
                            <th>Fri</th>
                            <th>Sat</th>
                            <th>Sun</th>
                        </tr>
                        </thead>
                        <tbody>
                        <tr>
                            <td>1</td><td>2</td><td class="calendar-today">3</td><td>4</td><td>5</td><td>6</td><td>7</td>
                        </tr>
                        <tr>
                            <td>8</td><td>9</td><td>10</td><td>11</td><td>12</td><td>13</td><td>14</td>
                        </tr>
                        <tr>
                            <td>15</td><td>16</td><td>17</td><td>18</td><td>19</td><td>20</td><td>21</td>
                        </tr>
                        <tr>
                            <td>22</td><td>23</td><td>24</td><td>25</td><td>26</td><td>27</td><td>28</td>
                        </tr>
                        </tbody>
                    </table>
                </section>

            </div>
        </div>
    </main>
</div>
</body>
</html>
