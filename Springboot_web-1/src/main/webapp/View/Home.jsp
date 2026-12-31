
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Home - Student Management System</title>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html {
    scroll-behavior: smooth;
}

body {
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: #f1f5f9;
    color: #1e293b;
}

/* HERO SECTION */

.hero-section {
    background: linear-gradient(135deg, #0f172a, #1e40af, #3b82f6);
    color: white;
    padding: 85px 20px;
    text-align: center;
}

.hero-content {
    max-width: 850px;
    margin: auto;
}

.hero-tag {
    display: inline-block;
    background: rgba(255,255,255,0.15);
    padding: 8px 18px;
    border-radius: 30px;
    font-size: 13px;
    margin-bottom: 22px;
    letter-spacing: 1px;
}

.hero-section h1 {
    font-size: clamp(30px, 5vw, 48px);
    font-weight: 750;
    margin-bottom: 18px;
    line-height: 1.2;
}

.hero-section p {
    max-width: 680px;
    margin: 0 auto 30px;
    color: #dbeafe;
    font-size: 17px;
    line-height: 1.8;
}

.hero-buttons {
    display: flex;
    justify-content: center;
    gap: 15px;
    flex-wrap: wrap;
}

.btn-cta {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
    padding: 14px 30px;
    background: #ef4444;
    color: white;
    text-decoration: none;
    border-radius: 7px;
    font-weight: 650;
    transition: 0.3s;
}

.btn-cta:hover {
    background: #dc2626;
    transform: translateY(-3px);
}

.btn-outline {
    background: transparent;
    border: 1px solid white;
}

.btn-outline:hover {
    background: white;
    color: #1e40af;
}

/* MAIN CONTAINER */

.main-container {
    max-width: 1200px;
    width: 100%;
    margin: 45px auto;
    padding: 0 22px;
}

.section-heading {
    margin-bottom: 22px;
}

.section-heading h2 {
    font-size: 24px;
    margin-bottom: 8px;
}

.section-heading p {
    font-size: 14px;
    color: #64748b;
}

/* STATISTICS */

.stats-grid {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 20px;
    margin-bottom: 55px;
}

.stat-card {
    background: white;
    padding: 24px;
    border-radius: 12px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.04);
    border-left: 5px solid #3b82f6;
    transition: 0.3s;
}

.stat-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 25px rgba(0,0,0,0.08);
}

.stat-icon {
    width: 45px;
    height: 45px;
    border-radius: 10px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 20px;
    margin-bottom: 15px;
}

.stat-card h3 {
    font-size: 13px;
    color: #64748b;
    font-weight: 600;
    text-transform: uppercase;
}

.stat-card p {
    font-size: 29px;
    font-weight: 750;
    margin-top: 8px;
}

/* FEATURES */

.features-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 24px;
    margin-bottom: 55px;
}

.feature-card {
    background: white;
    padding: 28px;
    border-radius: 12px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.04);
    border: 1px solid #e2e8f0;
    transition: 0.3s;
}

.feature-card:hover {
    transform: translateY(-6px);
    box-shadow: 0 12px 25px rgba(0,0,0,0.09);
    border-color: #93c5fd;
}

.feature-icon {
    width: 55px;
    height: 55px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #eff6ff;
    color: #2563eb;
    font-size: 24px;
    border-radius: 12px;
    margin-bottom: 20px;
}

.feature-card h3 {
    font-size: 18px;
    margin-bottom: 13px;
}

.feature-card p {
    color: #64748b;
    font-size: 14px;
    line-height: 1.7;
}

/* QUICK ACCESS */

.quick-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 20px;
    margin-bottom: 55px;
}

.quick-card {
    background: white;
    padding: 25px;
    border-radius: 12px;
    display: flex;
    align-items: center;
    gap: 20px;
    border: 1px solid #e2e8f0;
    text-decoration: none;
    color: #1e293b;
    transition: 0.3s;
}

.quick-card:hover {
    border-color: #3b82f6;
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(0,0,0,0.06);
}

.quick-icon {
    min-width: 50px;
    height: 50px;
    background: #eff6ff;
    color: #2563eb;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 10px;
    font-size: 22px;
}

.quick-info h3 {
    font-size: 16px;
    margin-bottom: 5px;
}

.quick-info p {
    color: #64748b;
    font-size: 13px;
}

/* BOTTOM CTA */

.bottom-cta {
    background: linear-gradient(120deg, #1e293b, #1d4ed8);
    color: white;
    padding: 40px 25px;
    border-radius: 14px;
    text-align: center;
    margin-bottom: 20px;
}

.bottom-cta h2 {
    font-size: 25px;
    margin-bottom: 12px;
}

.bottom-cta p {
    color: #dbeafe;
    margin-bottom: 22px;
    font-size: 14px;
    line-height: 1.7;
}

/* RESPONSIVE TABLET */

@media (max-width: 900px) {
    .stats-grid {
        grid-template-columns: repeat(2, 1fr);
    }

    .features-grid {
        grid-template-columns: repeat(2, 1fr);
    }

    .hero-section {
        padding: 65px 20px;
    }
}

/* RESPONSIVE MOBILE */

@media (max-width: 600px) {

    .hero-section {
        padding: 55px 18px;
    }

    .hero-section h1 {
        font-size: 30px;
    }

    .hero-section p {
        font-size: 14px;
        line-height: 1.7;
    }

    .hero-buttons {
        flex-direction: column;
        align-items: stretch;
        max-width: 280px;
        margin: auto;
    }

    .btn-cta {
        width: 100%;
        padding: 13px 20px;
    }

    .main-container {
        margin: 30px auto;
        padding: 0 15px;
    }

    .section-heading h2 {
        font-size: 21px;
    }

    .stats-grid {
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 12px;
        margin-bottom: 40px;
    }

    .stat-card {
        padding: 16px 12px;
    }

    .stat-card p {
        font-size: 23px;
    }

    .stat-card h3 {
        font-size: 11px;
    }

    .stat-icon {
        width: 38px;
        height: 38px;
        font-size: 17px;
    }

    .features-grid {
        grid-template-columns: 1fr;
        gap: 15px;
        margin-bottom: 40px;
    }

    .feature-card {
        padding: 22px;
    }

    .feature-card h3 {
        font-size: 17px;
    }

    .quick-grid {
        grid-template-columns: 1fr;
        gap: 12px;
        margin-bottom: 40px;
    }

    .quick-card {
        padding: 18px;
    }

    .bottom-cta {
        padding: 30px 18px;
    }

    .bottom-cta h2 {
        font-size: 21px;
    }
}

/* SMALL MOBILE */

@media (max-width: 360px) {
    .stats-grid {
        grid-template-columns: 1fr;
    }

    .hero-section h1 {
        font-size: 26px;
    }
}
</style>
</head>

<body>

<jsp:include page="common/header.jsp" />

<!-- HERO SECTION -->

<section class="hero-section">
    <div class="hero-content">

        <span class="hero-tag">
            <i class="fa-solid fa-graduation-cap"></i>
            STUDENT MANAGEMENT SYSTEM
        </span>

        <h1>Welcome to Student Portal</h1>

        <p>
            A centralized platform for students and faculty to manage
            academic profiles, attendance, courses, and examination
            schedules seamlessly.
        </p>

        <div class="hero-buttons">

            <a href="/login" class="btn-cta">
                Explore Portal
                <i class="fa-solid fa-arrow-right"></i>
            </a>

            <a href="/signup" class="btn-cta btn-outline">
                <i class="fa-solid fa-user-plus"></i>
                Get Started
            </a>

        </div>

    </div>
</section>

<main class="main-container">

    <!-- STATISTICS -->

    <div class="section-heading">
        <h2>System Overview</h2>
        <p>Quick insights into the academic management system.</p>
    </div>

    <div class="stats-grid">

        <div class="stat-card" style="border-color:#3b82f6;">
            <div class="stat-icon" style="background:#eff6ff;color:#2563eb;">
                <i class="fa-solid fa-users"></i>
            </div>
            <h3>Total Students</h3>
            <p>1,250+</p>
        </div>

        <div class="stat-card" style="border-color:#10b981;">
            <div class="stat-icon" style="background:#ecfdf5;color:#059669;">
                <i class="fa-solid fa-book-open"></i>
            </div>
            <h3>Active Courses</h3>
            <p>45</p>
        </div>

        <div class="stat-card" style="border-color:#f59e0b;">
            <div class="stat-icon" style="background:#fffbeb;color:#d97706;">
                <i class="fa-solid fa-chalkboard-user"></i>
            </div>
            <h3>Faculty Members</h3>
            <p>85</p>
        </div>

        <div class="stat-card" style="border-color:#8b5cf6;">
            <div class="stat-icon" style="background:#f5f3ff;color:#7c3aed;">
                <i class="fa-solid fa-award"></i>
            </div>
            <h3>Placements</h3>
            <p>92%</p>
        </div>

    </div>

    <!-- FEATURES -->

    <div class="section-heading">
        <h2>Key Management Features</h2>
        <p>Everything you need to manage your academic journey.</p>
    </div>

    <div class="features-grid">

        <div class="feature-card">
            <div class="feature-icon">
                <i class="fa-solid fa-book-open"></i>
            </div>
            <h3>Course Registration</h3>
            <p>
                Browse available departments, check elective credits,
                and enroll in academic semesters with ease.
            </p>
        </div>

        <div class="feature-card">
            <div class="feature-icon">
                <i class="fa-solid fa-calendar-check"></i>
            </div>
            <h3>Attendance Tracker</h3>
            <p>
                Track subject-wise attendance percentages and stay
                updated with your academic progress.
            </p>
        </div>

        <div class="feature-card">
            <div class="feature-icon">
                <i class="fa-solid fa-file-lines"></i>
            </div>
            <h3>Grades & Exams</h3>
            <p>
                View internal assessment marks, semester results,
                and examination information.
            </p>
        </div>

        <div class="feature-card">
            <div class="feature-icon">
                <i class="fa-solid fa-user-graduate"></i>
            </div>
            <h3>Student Profile</h3>
            <p>
                Maintain personal information, academic details,
                and student records in one place.
            </p>
        </div>

        <div class="feature-card">
            <div class="feature-icon">
                <i class="fa-solid fa-bell"></i>
            </div>
            <h3>Notifications</h3>
            <p>
                Stay informed about important announcements,
                academic updates, and upcoming activities.
            </p>
        </div>

        <div class="feature-card">
            <div class="feature-icon">
                <i class="fa-solid fa-headset"></i>
            </div>
            <h3>Student Support</h3>
            <p>
                Connect with the administration and submit
                enquiries for academic assistance.
            </p>
        </div>

    </div>

    <!-- QUICK ACCESS -->

    <div class="section-heading">
        <h2>Quick Access</h2>
        <p>Get started with the student portal.</p>
    </div>

    <div class="quick-grid">

        <a href="/login" class="quick-card">
            <div class="quick-icon">
                <i class="fa-solid fa-right-to-bracket"></i>
            </div>
            <div class="quick-info">
                <h3>Student Login</h3>
                <p>Access your student account.</p>
            </div>
        </a>

        <a href="/signup" class="quick-card">
            <div class="quick-icon">
                <i class="fa-solid fa-user-plus"></i>
            </div>
            <div class="quick-info">
                <h3>New Registration</h3>
                <p>Create your student account.</p>
            </div>
        </a>

    </div>

    <!-- BOTTOM CTA -->

    <section class="bottom-cta">

        <h2>Ready to Get Started?</h2>

        <p>
            Join the student portal and make your academic
            management easier, smarter, and more organized.
        </p>

        <a href="/signup" class="btn-cta">
            Register Now
            <i class="fa-solid fa-arrow-right"></i>
        </a>

    </section>

</main>

<jsp:include page="common/footer.jsp" />

</body>
</html>
