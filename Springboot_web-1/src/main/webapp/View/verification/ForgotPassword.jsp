<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Forgot Password</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex align-items-center justify-content-center" style="min-height: 100vh;">

<div class="card shadow-sm p-4" style="max-width: 420px; width: 100%; border-radius: 15px;">
    <div class="text-center mb-3">
        <h3 class="fw-bold text-primary">Forgot Password</h3>
        <p class="text-muted small">Enter your registered email address to receive an OTP.</p>
    </div>

    <c:if test="${not empty error}">
        <div class="alert alert-danger py-2 small">${error}</div>
    </c:if>

    <form action="sendResetOtp" method="post">
        <div class="mb-3">
            <label class="form-label fw-semibold">Email Address</label>
            <input type="email" name="email" class="form-control" placeholder="name@example.com" required>
        </div>

        <button type="submit" class="btn btn-primary w-100 py-2 fw-semibold">Send OTP</button>
    </form>

    <div class="text-center mt-3">
        <a href="login" class="text-decoration-none small">Back to Login</a>
    </div>
</div>

</body>
</html>