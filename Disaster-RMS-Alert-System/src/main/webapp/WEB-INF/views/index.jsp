<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Disaster Resource Management & Alert System</title>

  <!-- Google Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@600&family=Open+Sans:wght@400;600&display=swap" rel="stylesheet">

  <!-- Font Awesome -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

  <!-- Custom Styles -->
  <link href="css/style.css" rel="stylesheet" type="text/css" />
</head>
<body>
  <%@ include file="header.jsp" %>

  <div class="glass-card">
    <div class="app-icon"><i class="fas fa-shield-alt"></i></div>
    <h2 class="app-title">DisasterAlert</h2>
    <p class="subtitle">Disaster Resource Management & Alert System</p>

    <h5 class="choose-role">Choose Your Role</h5>

    <div class="role-buttons">
      <a href="a_login" class="admin"><i class="fas fa-user-shield"></i> Admin</a>
      <a href="ngo_login_reg" class="ngo"><i class="fas fa-hand-holding-heart"></i> NGO</a>
      <a href="volunteer_login_reg" class="volunteer"><i class="fas fa-people-group"></i> Volunteer</a>
      <a href="citizen_reg_login" class="citizen"><i class="fas fa-user"></i> Citizen</a>
    </div>
  </div>

  <%@ include file="footer.jsp" %>
</body>
</html>
