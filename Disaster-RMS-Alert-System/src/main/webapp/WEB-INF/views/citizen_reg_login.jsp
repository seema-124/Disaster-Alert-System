<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Citizen Login & Registration - DisasterAlert</title>

<!-- Font Awesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
<!-- External CSS -->
<link href="css/citizen_login_reg.css" rel="stylesheet" type="text/css" />

<%
    String success = (String) request.getAttribute("success");
    String msg = (String) request.getAttribute("msg");
%>

<script>
  function toggleForm(formName) {
    const loginForm = document.getElementById('login-form');
    const registerForm = document.getElementById('register-form');
    const loginBtn = document.getElementById('btn-login');
    const registerBtn = document.getElementById('btn-register');
    const formTitle = document.getElementById('form-title');

    if (formName === 'login') {
      loginForm.classList.add('visible');
      loginForm.classList.remove('hidden');
      registerForm.classList.add('hidden');
      registerForm.classList.remove('visible');

      loginBtn.classList.add('active');
      registerBtn.classList.remove('active');
      formTitle.textContent = "Citizen Login";

    } else {
      loginForm.classList.add('hidden');
      loginForm.classList.remove('visible');
      registerForm.classList.add('visible');
      registerForm.classList.remove('hidden');

      loginBtn.classList.remove('active');
      registerBtn.classList.add('active');
      formTitle.textContent = "Citizen Registration";
    }
  }

  window.onload = function() {
    const msg = "<%= msg != null ? msg : "" %>";
    const success = "<%= success != null ? success : "" %>";

    if (msg) {
        toggleForm('register'); // Show registration if error
    } else {
        toggleForm('login');    // Default login form
    }
  }
</script>
</head>

<body>

 <% if ((success != null && !success.isEmpty()) || (msg != null && !msg.isEmpty())) { %>
<div class="top-message <%= (success != null && !success.isEmpty()) ? "success" : "error" %>" 
     style="position:fixed;top:20px;right:20px;color:#fff;padding:14px 22px;border-radius:6px;z-index:9999;
            background:<%= (success != null && !success.isEmpty()) ? "green" : "red" %>;">
  <%= (success != null && !success.isEmpty()) ? success : msg %>
</div>
<script>
  setTimeout(function() {
    const messages = document.querySelectorAll('.top-message');
    messages.forEach(msgDiv => msgDiv.style.display = 'none');
  }, 4000);
</script>
<% } %> 

<div class="container">
  <!-- Main Header -->
  <div class="main-header">
    <i class="fas fa-user"></i>
    <h2>Disaster Alert</h2>
  </div>

  <!-- Toggle Buttons -->
  <div class="header-buttons">
    <button id="btn-login" class="active" onclick="toggleForm('login')">
      <i class="fa fa-sign-in-alt"></i> Login
    </button>
    <button id="btn-register" onclick="toggleForm('register')">
      <i class="fa fa-user-plus"></i> Register
    </button>
  </div>

  <div class="form-container">
    <h2 id="form-title" class="form-title">Citizen Login</h2>

    <!-- Login Form -->
    <form id="login-form" action="checkCitizenCredentials" method="post" class="hidden">
      <div class="form-group">
        <label for="login-email"><i class="fa fa-envelope"></i> Email Address</label>
        <input type="email" id="login-email" name="email" placeholder="citizen@example.com" required />
      </div>
      <div class="form-group">
        <label for="login-password"><i class="fa fa-lock"></i> Password</label>
        <input type="password" id="login-password" name="password" placeholder="Enter your password" required />
      </div>
      <button type="submit" class="submit-btn">
        <i class="fa fa-arrow-right-to-bracket"></i> Login
      </button>
    </form>

    <!-- Registration Form -->
    <form id="register-form" action="addNewCitizen" method="post" class="hidden">
      <div class="form-group">
        <label for="reg-name"><i class="fa fa-user"></i> Full Name</label>
        <input type="text" id="reg-name" name="name" placeholder="John Doe" required />
      </div>
      <div class="form-group">
        <label for="reg-email"><i class="fa fa-envelope"></i> Email Address</label>
        <input type="email" id="reg-email" name="email" placeholder="citizen@example.com" required />
      </div>
      <div class="form-group">
        <label for="reg-password"><i class="fa fa-lock"></i> Password</label>
        <input type="password" id="reg-password" name="password" placeholder="Create a password" required />
      </div>
      <div class="form-group">
        <label for="reg-address"><i class="fa fa-home"></i> Address</label>
        <input type="text" id="reg-address" name="address" placeholder="Your address" required />
      </div>
      <div class="form-group">
        <label for="reg-phone"><i class="fa fa-mobile"></i> Phone</label>
        <input type="text" id="reg-phone" maxlength="10" name="phone" placeholder="Your phone" required />
      </div>

      <button type="submit" class="submit-btn">
        <i class="fa fa-user-plus"></i> Register
      </button>
    </form>

    <div class="footer-links">
      <a href="index"><i class="fa-solid fa-arrow-left"></i> Back to Home</a>
    </div>
  </div>
</div>

</body>
</html>
