<%@page import="com.ips.pojo.Citizen"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Disaster RMS - Citizen Home</title>
    
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    
    <!-- External CSS -->
    <link href="css/citizen_home.css" rel="stylesheet" type="text/css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <script src="js/citizen_home.js"></script>
</head>
<body>

<%
	   Citizen c = (Citizen) session.getAttribute("citizen");

	    if (c == null) {
	%>
	        <script> window.location.href='citizen_reg_login'; </script>
	<%
	        return;
	    }
	%>
<div class="sidebar">

    <div class="profile-area">
        <img id="profileImg" src="" alt="Profile" class="profile-img"
             onerror="this.style.display='none'; document.getElementById('defaultIcon').style.display='block';">
        <i id="defaultIcon" class="fas fa-user-circle" style="display:none;"></i>
        <h3 id="citizenNameSidebar"><%= c.getName()%></h3>
    </div>

    <a onclick="showSection('homeSection')" class="active"><i class="fas fa-home"></i> Home</a>
    <a onclick="showSection('requestHelpForm')"><i class="fas fa-plus-circle"></i> Request Help</a>
    <a onclick="showSection('markSafeForm')"><i class="fas fa-check-circle"></i> Mark Safe</a>
    <a onclick="showSection('alertsSection')"><i class="fas fa-bell"></i> Nearby Alerts</a>
    <a onclick="showSection('profileSection')"><i class="fas fa-user"></i> Profile</a>
    <a href=citizen_reg_login><i class="fas fa-sign-out-alt"></i> Logout</a>
</div>

<div class="content">

    <section id="homeSection" class="section">
        <h2 class="welcome">Welcome, <span id="citizenName"><%=c.getName() %></span> 👋</h2>
        <p class="sub">You are logged in as a Citizen</p>

        <div class="emergency-banner" onclick="showSection('requestHelpForm')">
            <h3>🚨 Need Help?</h3>
            <p>Tap here to request emergency assistance</p>
        </div>

        <div class="card-container">
            <div class="card" onclick="showSection('requestHelpForm')">
                <div class="icon">🆘</div>
                <h3>Request Help</h3>
                <p>Get immediate assistance</p>
            </div>

            <div class="card" onclick="showSection('markSafeForm')">
                <div class="icon">✔️</div>
                <h3>Mark Safe</h3>
                <p>Notify others you're safe</p>
            </div>

            <div class="card" onclick="showSection('alertsSection')">
                <div class="icon">🔔</div>
                <h3>Nearby Alerts</h3>
                <p>View alerts near you</p>
            </div>
        </div>
    </section>

    <section id="requestHelpForm" class="section hidden">
    <h2>🆘 Request Help</h2>

    <form id="helpRequestForm" action="helpRequest" method="post" enctype="multipart/form-data">

        <label><strong>Incident Type:</strong></label>
        <select name="type" required>
            <option value="" disabled selected>Select type</option>
            <option value="Medical Emergency">Medical Emergency</option>
            <option value="Fire">Fire</option>
            <option value="Flood">Flood</option>
            <option value="Accident">Accident</option>
            <option value="Earthquake">Earthquake</option>
            <option value="Other">Other</option>
        </select>

        <label><strong>Urgency Level:</strong></label>
        <select name="urgency" required>
            <option value="" disabled selected>Select urgency</option>
            <option value="High">High (Life Threatening)</option>
            <option value="Medium">Medium</option>
            <option value="Low">Low</option>
        </select>

        <label><strong>Description of Emergency:</strong></label>
        <textarea name="desEmg" placeholder="Describe what happened, number of people affected..." required></textarea>

        <label><strong>No. of People Affected:</strong></label>
        <input type="number" name="affectedpeople" min="1" placeholder="Enter number of people" required>

        <label><strong>Location:</strong></label>
        <input type="text" name="location" placeholder="Enter your exact location" required>

        <label><strong>Nearby Landmark:</strong></label>
        <input type="text" name="nearbylandmark" placeholder="Example: Near City Hospital, Bridge, School">

        <label><strong>Upload Photo (optional):</strong></label>
        <input type="file" name="uploadImage" accept="image/*">

        <button type="submit" class="submit">Submit Request</button>
    </form>
</section>

    <section id="markSafeForm" class="section hidden">
    <h2>✔️ Mark Yourself Safe</h2>
    <p class="info-text">
        Confirm your safety so emergency teams and your registered contacts are notified.
    </p>

    <form id="markSafeSubmit" action="safeCitizen" method="post">

        <label><strong>Your Name:</strong></label>
        <input type="text" name="name" placeholder="Enter your full name" required>

        <label><strong>Phone Number:</strong></label>
        <input type="tel" name="phone" placeholder="Your active phone number" maxlength="10" required>

        <label><strong>Your Current Location:</strong></label>
        <input type="text" name="address" placeholder="Enter or auto-detect your location" required>

        <label><strong>Optional Message:</strong></label>
        <textarea name="msg" placeholder="Add a short message for family or emergency responders"></textarea>

        <button type="submit" class="safe-btn">
            ✔️ Mark Me Safe
        </button>
    </form>
</section>
	
    <section id="alertsSection" class="section hidden">
    	<form id="locationForm" action="nearbyAlerts" method="post">
        <h2>🔔 Nearby Alerts</h2>
	        <!-- <input type="hidden" name="latitude" id="lat">
	    	<input type="hidden" name="longitude" id="lon">
	    	
		<h2>Nearby Alerts</h2> -->
		<%-- 
				<c:forEach var="a" items="${alerts}">
				    <div class="alert-box">
				        <h3>${a.type} - ${a.severity}</h3>
				        <p>${a.description}</p>
				        <small>${a.timestamp}</small>
				    </div>
		</c:forEach> --%>
        <div class="alert">
            <h3>⚠️ Flood Warning</h3>
            <p>High severity • 2 km away • 10 mins ago</p>
        </div>
        <div class="alert critical">
            <h3>🔥 Fire Incident</h3>
            <p>Critical • 1.2 km away • 5 mins ago</p>
        </div>
        </form>
    </section>
   
    <section id="profileSection" class="section hidden">
    <h2>👤 My Profile</h2>
		 
    <form id="profileForm">

        <label><strong>Citizen ID:</strong></label>
        <input type="text" id="citizenid" value="<%= c.getCitizenid() %>" readonly>

        <label><strong>Name:</strong></label>
        <input type="text" id="name" value="<%= c.getName() %>" readonly>

        <label><strong>Email:</strong></label>
        <input type="email" id="email" value="<%= c.getEmail() %>" readonly>

        <label><strong>Phone:</strong></label>
        <input type="text" id="phone" value="<%= c.getPhone() %>" maxlength="10" readonly>

        <label><strong>Address:</strong></label>
        <textarea id="address" rows="3" readonly><%= c.getAddress() %></textarea>
    </form>
</section>


</div>
</body>
</html>
