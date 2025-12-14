<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Volunteer Login & Registration - DisasterAlert</title>

<!-- Font Awesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />

<!-- External CSS -->
<link href="css/volunteer_login_reg.css" rel="stylesheet" type="text/css" />

<%
    String success = (String) request.getAttribute("success");
    String msg = (String) request.getAttribute("msg");
%>

<script>
function togglePassword(fieldId, iconElement) {
    const field = document.getElementById(fieldId);

    if (field.type === "password") {
      field.type = "text";
      iconElement.classList.remove("fa-eye");
      iconElement.classList.add("fa-eye-slash");
    } else {
      field.type = "password";
      iconElement.classList.remove("fa-eye-slash");
      iconElement.classList.add("fa-eye");
    }
  }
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
      formTitle.textContent = "Volunteer Login";
    } else {
      loginForm.classList.add('hidden');
      loginForm.classList.remove('visible');
      registerForm.classList.add('visible');
      registerForm.classList.remove('hidden');

      loginBtn.classList.remove('active');
      registerBtn.classList.add('active');
      formTitle.textContent = "Volunteer Registration";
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

  <!-- 🔷 Main Header -->
  <div class="main-header">
    <i class="fas fa-people-group"></i>
    <h2>Disaster Alert</h2>
  </div>

  <!-- 🔸 Toggle Buttons -->
  <div class="header-buttons">
    <button id="btn-login" class="active" onclick="toggleForm('login')">
      <i class="fa fa-sign-in-alt"></i> Login
    </button>
    <button id="btn-register" onclick="toggleForm('register')">
      <i class="fa fa-user-plus"></i> Register
    </button>
  </div>

  <div class="form-container">
    <h2 id="form-title" class="form-title">Volunteer Login</h2><br>

    <!-- Volunteer Login Form -->
    <form id="login-form" action="checkVolunteerCredentials" method="post" class="hidden">
      <div class="form-group">
        <label for="volunteer-id"><i class="fa fa-id-card"></i> Volunteer ID</label>
        <input type="text" id="volunteer-id" name="volunteerId" placeholder="1001" required />
      </div>
      <div class="form-group">
  <label for="login-password"><i class="fa fa-lock"></i> Password</label>
  <div class="password-wrapper">
    <input type="password" id="login-password" name="password" placeholder="Enter your password" required />
    <i class="fa fa-eye toggle-password" onclick="togglePassword('login-password', this)"></i>
  </div>
</div>
      <button type="submit" class="submit-btn">
        <i class="fa fa-arrow-right-to-bracket"></i> Login
      </button>
    </form>

    <!-- Volunteer Registration Form -->
    <form id="register-form" action="addNewVolunteer" method="post" class="hidden">
      <div class="form-group">
        <label for="volunteer-id"><i class="fa fa-id-card"></i> Volunteer ID</label>
        <input type="text" id="volunteer-id" name="volunteerId" placeholder="1001" maxlength="10" required />
      </div>

      <div class="form-group">
        <label for="name"><i class="fa fa-user"></i> Full Name</label>
        <input type="text" id="name" name="name" placeholder="John Doe" required />
      </div>

      <div class="form-group">
        <label for="email"><i class="fa fa-envelope"></i> Email Address</label>
        <input type="email" id="email" name="email" placeholder="volunteer@example.com" required />
      </div>

      <div class="form-group">
  		<label for="password"><i class="fa fa-lock"></i> Password</label>
  		<div class="password-wrapper">
    		<input type="password" id="reg-password" name="password" placeholder="Create a password" required/>
    		<i class="fa fa-eye toggle-password" onclick="togglePassword('password', this)"></i>
    		
  		</div>
	  </div>


      <div class="form-group">
        <label for="phone"><i class="fa fa-phone"></i> Phone</label>
        <input type="text" id="phone" name="phone" placeholder="9876543210" maxlength="10" required />
      </div>

      <div class="form-group">
        <label for="location"><i class="fa fa-map-marker-alt"></i> Location</label>
        <input type="text" id="location" name="location" placeholder="Your city or area" required />
      </div>

      <!-- 🔽 Skills Dropdown -->
      <div class="form-group">
        <label for="skills"><i class="fa fa-tools"></i> Skills</label>
        <select id="skills" name="skills" required>
          <option value="">Select your skill</option>
          <option value="Medical Aid">Medical Aid</option>
          <option value="Rescue Operations">Rescue Operations</option>
          <option value="Food Distribution">Food Distribution</option>
          <option value="Communication Support">Communication Support</option>
          <option value="Technical Support">Technical Support</option>
        </select>
      </div>

      <!-- 🔽 Availability Dropdown -->
      <div class="form-group">
        <label for="availability"><i class="fa fa-clock"></i> Availability</label>
        <select id="availability" name="availability" required>
          <option value="">Select availability</option>
          <option value="Full-Time">Full-Time</option>
          <option value="Part-Time">Part-Time</option>
          <option value="On-Call">On-Call</option>
        </select>
      </div>

      <button type="submit" class="submit-btn">
        <i class="fa fa-user-plus"></i> Register
      </button>
    </form>

    <br><br>
    <div class="footer-links">
      <a href="index"><i class="fa-solid fa-arrow-left"></i> Back to Home</a>
    </div>
  </div>
</div>

</body>
</html>
