<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login - Disaster RMS</title>

    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <!-- External CSS -->
    <link href="css/admin_login.css" rel="stylesheet" type="text/css">
</head>
<body>
    <div class="login-container">
        <div class="login-card">
            <div class="login-header">
                <!-- Disaster-themed alert icon -->
                <i class="fas fa-exclamation-triangle icon"></i>
                <h2>Disaster Alert - Admin Login</h2>
                <p>Disaster Resource Management & Alert System</p>
            </div>

            <form action="checkAdminCredentials" method="post">
                <div class="form-group">
                    <label for="adminid">Admin Id</label>
                    <input type="id" id="adminid" name="adminid" class="form-control" placeholder="A1001" required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" class="form-control" placeholder="Enter your password" required>
                </div>

                <button type="submit" class="btn-login">
                    <i class="fa-solid fa-right-to-bracket"></i> Login
                </button>

                <div class="footer-links">
                    <a href="index"><i class="fa-solid fa-arrow-left"></i> Back to Home</a>
                </div>
            </form>
        </div>
    </div>

    <%@ include file="footer.jsp" %>
</body>
</html>
