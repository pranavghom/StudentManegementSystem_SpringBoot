
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<style>
:root {
    --nav-bg: #1e293b;
    --nav-hover: #3b82f6;
    --text-color: #f8fafc;
    --text-muted: #94a3b8;
}

.navbar, .navbar * {
    box-sizing: border-box;
}

.navbar {
    background: var(--nav-bg);
    font-family: 'Segoe UI', Tahoma, sans-serif;
    padding: 0 40px;
    min-height: 70px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 4px 20px rgba(0,0,0,0.15);
    position: sticky;
    top: 0;
    z-index: 1000;
}

.navbar-brand {
    color: var(--text-color);
    font-size: 24px;
    font-weight: 700;
    text-decoration: none;
    display: flex;
    align-items: center;
    gap: 10px;
    white-space: nowrap;
}

.navbar-nav {
    list-style: none;
    display: flex;
    align-items: center;
    margin: 0;
    padding: 0;
    gap: 10px;
}

.nav-item .nav-link {
    display: block;
    color: var(--text-muted);
    text-decoration: none;
    font-size: 14px;
    font-weight: 500;
    padding: 10px 15px;
    border-radius: 6px;
    transition: 0.3s;
    white-space: nowrap;
}

.nav-item .nav-link:hover {
    color: white;
    background: rgba(255,255,255,0.08);
}

.nav-item .btn-signup {
    background: var(--nav-hover);
    color: white !important;
    box-shadow: 0 4px 10px rgba(59,130,246,0.3);
}

.nav-item .btn-signup:hover {
    background: #2563eb;
    transform: translateY(-2px);
}

/* Hamburger Button */

.menu-toggle {
    display: none;
    background: transparent;
    border: 1px solid rgba(255,255,255,0.2);
    color: white;
    font-size: 23px;
    padding: 7px 12px;
    border-radius: 6px;
    cursor: pointer;
}

/* Mobile Responsive */

@media (max-width: 850px) {

    .navbar {
        padding: 0 18px;
        min-height: 65px;
    }

    .navbar-brand {
        font-size: 21px;
    }

    .menu-toggle {
        display: block;
    }

    .navbar-nav {
        position: absolute;
        top: 65px;
        left: 0;
        width: 100%;
        background: var(--nav-bg);
        display: none;
        flex-direction: column;
        align-items: stretch;
        gap: 5px;
        padding: 15px 18px 20px;
        box-shadow: 0 8px 15px rgba(0,0,0,0.15);
    }

    .navbar-nav.active {
        display: flex;
    }

    .nav-item .nav-link {
        padding: 13px 15px;
        font-size: 15px;
    }

    .nav-item .btn-signup {
        text-align: center;
    }
}
</style>

<nav class="navbar">

    <a href="/home" class="navbar-brand">
        <span>🎓</span> StudentPortal
    </a>

    <button class="menu-toggle"
            id="menuToggle"
            type="button"
            aria-label="Toggle navigation"
            aria-expanded="false"
            aria-controls="navbarMenu">
        <i class="fa-solid fa-bars"></i>
    </button>

    <ul class="navbar-nav" id="navbarMenu">

        <li class="nav-item">
            <a class="nav-link" href="/home">Home</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="/login">Student Login</a>
        </li>

        <li class="nav-item">
            <a class="nav-link btn-signup" href="/signup">
                <i class="fa-solid fa-user-plus"></i>
                Student Registration
            </a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="/adminSignin">Admin Login</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="/viewAllStudentsPage">About Us</a>
        </li>

    </ul>

</nav>

<script>
(function () {

    const toggle = document.getElementById("menuToggle");
    const menu = document.getElementById("navbarMenu");
    const icon = toggle.querySelector("i");

    toggle.addEventListener("click", function () {

        const isOpen = menu.classList.toggle("active");

        toggle.setAttribute("aria-expanded", isOpen);

        icon.className = isOpen
            ? "fa-solid fa-xmark"
            : "fa-solid fa-bars";

    });

    // Close menu after clicking a link
    menu.querySelectorAll("a").forEach(function (link) {

        link.addEventListener("click", function () {

            menu.classList.remove("active");
            toggle.setAttribute("aria-expanded", "false");
            icon.className = "fa-solid fa-bars";

        });

    });

    // Close menu when switching to desktop
    window.addEventListener("resize", function () {

        if (window.innerWidth > 850) {
            menu.classList.remove("active");
            toggle.setAttribute("aria-expanded", "false");
            icon.className = "fa-solid fa-bars";
        }

    });

})();
</script>
