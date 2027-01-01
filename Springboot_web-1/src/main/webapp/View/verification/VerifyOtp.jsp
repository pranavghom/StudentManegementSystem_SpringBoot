
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>OTP Verification</title>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: linear-gradient(135deg, #e0e7ff, #f8fafc);
    padding: 20px;
}

.otp-container {
    width: 100%;
    max-width: 420px;
    background: white;
    padding: 35px 30px;
    border-radius: 15px;
    box-shadow: 0 8px 30px rgba(0,0,0,0.10);
    text-align: center;
}

.otp-icon {
    font-size: 50px;
    margin-bottom: 15px;
}

h2 {
    color: #1e293b;
    margin-bottom: 10px;
}

.description {
    color: #64748b;
    font-size: 14px;
    line-height: 1.6;
    margin-bottom: 25px;
}

.email {
    color: #2563eb;
    font-weight: bold;
}

.otp-input {
    width: 100%;
    padding: 14px;
    font-size: 24px;
    letter-spacing: 12px;
    text-align: center;
    border: 1px solid #cbd5e1;
    border-radius: 8px;
    outline: none;
    margin-bottom: 18px;
}

.otp-input:focus {
    border-color: #2563eb;
    box-shadow: 0 0 0 3px rgba(37,99,235,0.12);
}

.timer {
    color: #dc2626;
    font-size: 15px;
    font-weight: bold;
    margin-bottom: 20px;
}

.verify-btn {
    width: 100%;
    padding: 13px;
    background: #2563eb;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
}

.verify-btn:hover {
    background: #1d4ed8;
}

.verify-btn:disabled {
    background: #94a3b8;
    cursor: not-allowed;
}

.resend {
    margin-top: 20px;
    font-size: 14px;
    color: #64748b;
}

.resend a {
    color: #2563eb;
    text-decoration: none;
    font-weight: bold;
}

.resend a:hover {
    text-decoration: underline;
}

@media(max-width: 480px) {
    .otp-container {
        padding: 28px 20px;
    }

    .otp-input {
        font-size: 21px;
    }
}
</style>
</head>

<body>

<div class="otp-container">

    <div class="otp-icon">📩</div>

    <h2>OTP Verification</h2>

    <p class="description">
        We have sent a verification code to your registered email address.
        <br>
        <span class="email">${email}</span>
    </p>

    <form action="/verifyOtp" method="post">
<input type="hidden" name="email" value="${email}">
        <input
            type="text"
            name="otp"
            id="otp"
            class="otp-input"
            placeholder="------"
            maxlength="6"
            pattern="[0-9]{6}"
            inputmode="numeric"
            autocomplete="one-time-code"
            required>

        <div class="timer">
            Time Remaining: <span id="countdown">05:00</span>
        </div>

        <button type="submit" id="verifyBtn" class="verify-btn">
            Verify OTP
        </button>

    </form>

    <div class="resend">
        Didn't receive OTP?
        <a href="/resendOtp?email=${email}">Resend OTP</a>
    </div>

</div>

<script>
    // Remaining seconds should come from your backend.
    let remainingSeconds = Number("${remainingSeconds}");

    if (!Number.isFinite(remainingSeconds) || remainingSeconds <= 0) {
        remainingSeconds = 300;
    }

    const countdown = document.getElementById("countdown");
    const verifyBtn = document.getElementById("verifyBtn");
    const otpInput = document.getElementById("otp");

    function updateTimer() {

        let minutes = Math.floor(remainingSeconds / 60);
        let seconds = remainingSeconds % 60;

        countdown.textContent =
            String(minutes).padStart(2, '0') + ":" +
            String(seconds).padStart(2, '0');

        if (remainingSeconds <= 0) {
            clearInterval(timerInterval);

            countdown.textContent = "Expired";
            verifyBtn.disabled = true;
            otpInput.disabled = true;

            Swal.fire({
                icon: 'error',
                title: 'OTP Expired!',
                text: 'Please request a new OTP.',
                confirmButtonColor: '#2563eb'
            });

            return;
        }

        remainingSeconds--;
    }

    updateTimer();

    const timerInterval = setInterval(updateTimer, 1000);
</script>

<c:if test="${not empty success}">
<script>
Swal.fire({
    icon: 'success',
    title: 'Verified Successfully!',
    text: '${success}',
    confirmButtonText: 'Continue',
    confirmButtonColor: '#2563eb'
}).then(() => {
    window.location.href = '/login';
});
</script>
</c:if>

<c:if test="${not empty error}">
<script>
Swal.fire({
    icon: 'error',
    title: 'Verification Failed!',
    text: '${error}',
    confirmButtonColor: '#dc2626'
});
</script>
</c:if>

</body>
</html>
