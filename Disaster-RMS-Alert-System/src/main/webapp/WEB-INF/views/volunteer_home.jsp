<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Volunteer Dashboard - Disaster RMS</title>
    
 	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" />
	<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
    <link href="css/volunteer_home1.css" rel="stylesheet" type="text/css" />
</head>
<body>

<%-- Session Check: Redirect to login if session is null --%>
<c:if test="${empty volunteer}">
    <script> window.location.href='volunteer_login_reg'; </script>
</c:if>

<div class="sidebar">
    <div class="profile-area">
        <i class="fas fa-user-shield" style="font-size: 50px; color: #2ecc71;"></i>
        <h3 id="volunteerNameSidebar">${volunteer.name}</h3>
        <p style="color: #bdc3c7; font-size: 12px;">ID: #${volunteer.volunteerId}</p>
    </div>

    <a onclick="showSection('homeSection', this)" class="nav-link active"><i class="fas fa-home"></i> Home</a>
    <a onclick="showSection('tasksSection', this)" class="nav-link"><i class="fas fa-clipboard-list"></i> My Tasks</a>
    <a onclick="showSection('mapSection', this)" class="nav-link"><i class="fas fa-map-marked-alt"></i> Area Map</a>
    <a onclick="showSection('profileSection', this)" class="nav-link"><i class="fas fa-user-circle"></i> Profile</a>
    
    <a href="volunteer_login_reg"><i class="fas fa-sign-out-alt"></i> Logout</a>
</div>

<div class="content">

    <section id="homeSection" class="section">
        <h2 class="welcome">Hero, Welcome Back!👋</h2>
        <p class="sub">You are serving in <b>${volunteer.location}</b></p>

        <div class="emergency-banner" onclick="showSection('tasksSection')">
            <h3>📋 New Tasks Assigned?</h3>
            <p>Click here to check and update your relief progress</p>
        </div>

        <div class="card-container">
            <div class="card" onclick="showSection('tasksSection')">
                <div class="icon">📝</div>
                <h3>Tasks</h3>
                <p>View assignments</p>
            </div>
            <div class="card" onclick="showSection('mapSection')">
                <div class="icon">📍</div>
                <h3>Map</h3>
                <p>View operational area</p>
            </div>
            <div class="card" onclick="showSection('profileSection')">
                <div class="icon">👤</div>
                <h3>Profile</h3>
                <p>Personal details</p>
            </div>
        </div>
    </section>

    <section id="tasksSection" class="section hidden" style="display:none;">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
        <h2>📋 My Assigned Tasks</h2>
        
        <select id="taskStatusFilter" class="form-control" style="width: 180px; padding: 5px; border-radius: 5px;">
            <option value="all">All Status</option>
            <option value="Pending">Pending</option>
            <option value="In Progress">In Progress</option>
            <option value="Resolved">Resolved</option>
        </select>
    </div>
    
    <c:if test="${empty taskList}">
        <div class="task-box">
            <p class="text-muted">No active tasks assigned yet. Check back soon.</p>
        </div>
    </c:if>

    <c:forEach var="task" items="${taskList}">
        <div class="task-box task-card" data-status="${task.status}" style="margin-bottom: 20px; border-left: 5px solid ${task.status == 'Resolved' ? '#2ecc71' : '#f1c40f'};">
            <div style="display: flex; justify-content: space-between; align-items: flex-start;">
                <div>
                    <h3 style="color: #2c3e50;">${task.type} <span style="font-size: 12px; background: #eee; padding: 2px 8px; border-radius: 10px;">ID: #${task.requestid}</span></h3>
                    <p><strong>📍 Location:</strong> ${task.location}</p>
                    <p><strong>⚠️ Urgency:</strong> ${task.urgency}</p>
                    <p><strong>📝 Note:</strong> ${task.desEmg}</p>
                    <p><strong>Current Status:</strong> 
                        <span class="badge" style="color: ${task.status == 'Resolved' ? 'green' : 'orange'}">
                            ${task.status}
                        </span>
                    </p>
                </div>
                
                <div style="background: #f9f9f9; padding: 15px; border-radius: 8px; border: 1px solid #ddd;">
                    <form action="updateTaskStatus" method="post">
                        <input type="hidden" name="requestId" value="${task.requestid}">
                        <label style="font-size: 12px; font-weight: bold; display: block; margin-bottom: 5px;">Update Status:</label>
                        <select name="status" class="form-control" style="padding: 5px; margin-bottom: 10px; width: 100%;">
                            <option value="Pending" ${task.status == 'Pending' ? 'selected' : ''}>Pending</option>
                            <option value="In Progress" ${task.status == 'In Progress' ? 'selected' : ''}>In Progress</option>
                            <option value="Resolved" ${task.status == 'Resolved' ? 'selected' : ''}>Resolved</option>
                        </select>
                        <button type="submit" style="background: #27ae60; color: white; border: none; padding: 5px 15px; border-radius: 4px; cursor: pointer; width: 100%;">
                            Save Changes
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </c:forEach>
</section>

    <section id="mapSection" class="section hidden" style="display:none;">
        <h2>📍 Operational Map</h2>
        <p class="text-muted">Assigned Base: ${volunteer.location}</p>
        <div id="map"></div>
    </section>

    <section id="profileSection" class="section hidden" style="display:none;">
        <h2>👤 Volunteer Profile</h2>
        <div class="card p-4 shadow-sm" style="text-align: left;">
            <p><strong>Volunteer ID:</strong> ${volunteer.volunteerId}</p>
            <p><strong>Name:</strong> ${volunteer.name}</p>
            <p><strong>Phone:</strong> ${volunteer.phone}</p>
            <p><strong>Email:</strong> ${volunteer.email}</p>
            <p><strong>Base Location:</strong> ${volunteer.location}</p>
            <p><strong>Skills:</strong> ${volunteer.skills}</p>
            <p><strong>Availability:</strong> ${volunteer.availability}</p>
        </div>
    </section>

</div>

<script>
function showSection(sectionId, element) {
    // Hide all sections
    document.querySelectorAll('.section').forEach(sec => {
        sec.style.display = 'none';
    });
    
    // Show selected section
    const target = document.getElementById(sectionId);
    if (target) {
        target.style.display = 'block';
    }
    
    // Update active class in sidebar
    if (element) {
        document.querySelectorAll('.sidebar a').forEach(link => {
            link.classList.remove('active');
        });
        element.classList.add('active');
    }
}

let map; 

function initMap() {
    if (map) return; 
    map = L.map('map').setView([22.7196, 75.8577], 13);

    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
        attribution: '&copy; OpenStreetMap contributors'
    }).addTo(map);

    // Add a marker for the Volunteer's Base Location
    const baseMarker = L.marker([22.7196, 75.8577]).addTo(map)
        .bindPopup('<b>Volunteer Base</b><br>${volunteer.location}')
        .openPopup();
}

// Update existing showSection function to trigger the map load
function showSection(sectionId, element) {
    document.querySelectorAll('.section').forEach(sec => {
        sec.style.display = 'none';
    });
    
    const target = document.getElementById(sectionId);
    if (target) {
        target.style.display = 'block';
        
        // Load map only when mapSection is visible
        if(sectionId === 'mapSection') {
            setTimeout(() => {
                initMap();
                map.invalidateSize(); 
            }, 100);
        }
    }
    
    if (element) {
        document.querySelectorAll('.sidebar a').forEach(link => {
            link.classList.remove('active');
        });
        element.classList.add('active');
    }
}
document.getElementById('taskStatusFilter').addEventListener('change', function() {
    const selectedStatus = this.value;
    const taskCards = document.querySelectorAll('.task-card');

    taskCards.forEach(card => {
        const cardStatus = card.getAttribute('data-status');
        
        if (selectedStatus === 'all' || cardStatus === selectedStatus) {
            card.style.display = 'block';
        } else {
            card.style.display = 'none';
        }
    });
});
</script>

</body>
</html>