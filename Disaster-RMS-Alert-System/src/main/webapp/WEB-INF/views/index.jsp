<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Disaster Management & Alert System</title>

  <!-- Google Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@600&family=Open+Sans:wght@400;600&display=swap" rel="stylesheet">

  <!-- Font Awesome -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

  <!-- Custom Styles -->
  <link href="css/style1.css" rel="stylesheet" type="text/css" />
</head>
<body class="bg-home">
<%@ include file="header.jsp" %>
<main>
		<section class="hero-container">
			<img src="images/img.jpg" alt="Disaster Response"
				class="hero-image">

			<div class="hero-overlay">
				<div class="hero-content">
					<h2>Welcome to DisasterAlert</h2>
				</div>
				</d>
		</section>

		<section class="role-selection">
    <div class="card-container">
        <div class="role-card">
            <i class="fas fa-user-shield admin-icon"></i>
            <h4>Administrator</h4>
            <p>Manage system settings, verify NGOs, and oversee disaster response alerts.</p>
            <a href="a_login" class="btn btn-admin">Admin Login</a>
        </div>

        <div class="role-card">
            <i class="fas fa-hand-holding-heart ngo-icon"></i>
            <h4>NGO Partner</h4>
            <p>Register your organization to provide resources and coordinate aid.</p>
            <a href="ngo_login_reg" class="btn btn-ngo">NGO Login</a>
        </div>

        <div class="role-card">
            <i class="fas fa-people-group volunteer-icon"></i>
            <h4>Volunteer</h4>
            <p>Join the frontline to assist citizens and support relief operations.</p>
            <a href="volunteer_login_reg" class="btn btn-volunteer">Join Now</a>
        </div>

        <div class="role-card">
            <i class="fas fa-user citizen-icon"></i>
            <h4>Citizen</h4>
            <p>Report emergencies, get real-time alerts, and request immediate help.</p>
            <a href="citizen_reg_login" class="btn btn-citizen">Access Help</a>
        </div>
    </div>
	</section>
    </main>

    <%@ include file="footer.jsp" %>
</body>
</html>
