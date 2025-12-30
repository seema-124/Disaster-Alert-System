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

        <div class="emergency-banner" onclick="sendSOS()">
			    <h3>🚨 EMERGENCY SOS</h3>
			    <p>Tap here to send your Live Location to nearby NGOs instantly</p>
		</div>

        <div class="card-container">
            <div class="card" onclick="showSection('requestHelpForm')">
                <div class="icon">🆘</div>
                <h3>🚨 Need Help?</h3>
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
    <h2>Nearby Emergency Alerts</h2>
    <button id="enableAlertsBtn" onclick="loadNearbyAlerts()" class="btn-refresh">
        <i class="fas fa-sync-alt"></i> Check Nearby Alerts
    </button>
    
    <div id="alertsContainer">
        <p>Click the button above to see alerts near your location.</p>
    </div>
    <small id="alertsLastUpdated"></small>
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

<script>
// 1. Navigation Logic
function showSection(sectionId) {
    document.querySelectorAll('.section').forEach(sec => {
        sec.style.display = 'none';
    });
    document.getElementById(sectionId).style.display = 'block';
}

// 2. Alerts Logic
const alertIcons = {
    "Earthquake": "🌋",
    "Fire": "🔥",
    "Flood": "🌊",
    "Medical Emergency": "🚑"
};

function loadNearbyAlerts() {
    const container = document.getElementById("alertsContainer");
    const lastUpdated = document.getElementById("alertsLastUpdated");
    const btn = document.getElementById("enableAlertsBtn");

    if (!navigator.geolocation) {
        container.innerHTML = "Geolocation not supported by browser.";
        return;
    }

    container.innerHTML = "<p><i class='fas fa-spinner fa-spin'></i> Getting your location...</p>";

    navigator.geolocation.getCurrentPosition(position => {
        const lat = position.coords.latitude;
        const lon = position.coords.longitude;
        
        console.log("Coords:", lat, lon);
        
        const contextPath = window.location.pathname.split('/')[1]; 
        const apiUrl = "/" + contextPath + "/api/alerts/nearby?lat=" + lat + "&lon=" + lon;

        fetch(apiUrl)
            .then(res => res.json())
            .then(data => {
                console.log("API Data:", data);
                let html = "";
                if (!data || data.length === 0) {
                    html = "<div style='padding:20px; background:#e8f5e9; border-radius:10px;'>No nearby live alerts 🎉</div>";
                } else {
                	
                	data.forEach(a => {
                	    const icon = alertIcons[a.type] || '⚠️';
                	    const distanceText = a.distance.toFixed(1) + ' km away';
                	    
                	    // Google Maps link realistic feel deta hai
                	    const mapUrl = `https://www.google.com/maps?q=${a.lat},${a.lon}`;

                	    html += `
                	        <div class="alert-card" style="border-left: 5px solid #ff4b2b; background: #fff; padding: 15px; margin-bottom: 15px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
                	            <div style="display: flex; justify-content: space-between; align-items: start;">
                	                <h3 style="margin: 0; color: #d32f2f;">${icon} ${a.type}</h3>
                	                <span style="background: #ffebee; color: #c62828; padding: 2px 8px; border-radius: 12px; font-size: 12px; font-weight: bold;">LIVE</span>
                	            </div>
                	            <p style="margin: 10px 0; color: #333; font-weight: 500;">${a.description}</p>
                	            <div style="font-size: 13px; color: #666; display: flex; justify-content: space-between;">
                	                <span>📍 ${distanceText}</span>
                	                <span>📅 ${new Date(a.createdAt).toLocaleString()}</span>
                	            </div>
                	            <hr style="border: 0; border-top: 1px solid #eee; margin: 10px 0;">
                	            <a href="${mapUrl}" target="_blank" style="color: #1a73e8; text-decoration: none; font-size: 13px; font-weight: bold;">
                	                <i class="fas fa-map-marker-alt"></i> View exact location on Map
                	            </a>
                	        </div>`;
                	});
                }
                container.innerHTML = html;
                lastUpdated.innerText = "Last updated: " + new Date().toLocaleTimeString();
            })
            .catch(err => {
                container.innerHTML = "<p style='color:red;'>Error fetching data from API. Check Server Console.</p>";
                console.error("Fetch Error:", err);
            });
    }, error => {
        container.innerHTML = "<p>Please allow location access in your browser settings.</p>";
    });
}

function sendSOS() {
    if (confirm("🚨 SOS ALERT! Do you want to send your live location to NGOs?")) {
        if (!navigator.geolocation) {
            alert("Geolocation is not supported by your browser.");
            return;
        }

        navigator.geolocation.getCurrentPosition(position => {
            const lat = position.coords.latitude;
            const lon = position.coords.longitude;

            // Form data prepare
            const formData = new URLSearchParams();
            formData.append('type', 'SOS Emergency');
            formData.append('urgency', 'High');
            formData.append('desEmg', 'URGENT: SOS Button Triggered! Citizen needs immediate help.');
            formData.append('affectedpeople', '1');
            formData.append('location', 'Lat: ' + lat + ', Lon: ' + lon);
            formData.append('requestType', 'SOS'); //to identify Controller

            //helpRequest mapping
            fetch('helpRequest', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: formData
            }).then(res => {
                alert("✅ SOS Sent! Emergency teams have been notified.");
                window.location.reload();
            }).catch(err => {
                alert("❌ SOS Failed. Please try manually through the form.");
            });

        }, error => {
            alert("Please allow location access for SOS features.");
        });
    }
}

// Default view 
showSection('homeSection');
</script>

</div>
</body>
</html>
