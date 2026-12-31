<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Reset Password</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex align-items-center justify-content-center" style="min-height: 100vh;">

<div class="card shadow-sm p-4" style="max-width: 420px; width: 100%; border-radius: 15px;">
    <div class="text-center mb-3">
        <h3 class="fw-bold text-primary">Reset Password</h3>
        <p class="text-muted small">Enter the OTP sent to <strong>${email}</strong> and your new password.</p>
    </div>

    <c:if test="${not empty msg}">
        <div class="alert alert-success py-2 small">${msg}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger py-2 small">${error}</div>
    </c:if>

    <form action="resetPassword" method="post">
        <input type="hidden" name="email" value="${email}">

        <div class="mb-3">
            <label class="form-label fw-semibold">6-Digit OTP</label>
            <input type="text" name="otp" class="form-control text-center fw-bold"
                   maxlength="6" placeholder="000000" required style="letter-spacing: 6px;">
        </div>

        <div class="mb-3">
            <label class="form-label fw-semibold">New Password</label>
            <input type="password" name="newPassword" class="form-control" placeholder="Enter new password" required>
        </div>

        <button type="submit" class="btn btn-success w-100 py-2 fw-semibold">Update Password</button>
    </form>
</div>

</body>
</html>