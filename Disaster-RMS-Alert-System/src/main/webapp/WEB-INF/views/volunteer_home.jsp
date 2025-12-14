<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Volunteer Dashboard</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" 
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <script src="https://maps.googleapis.com/maps/api/js?key=YOUR_API_KEY"></script>  

    <!-- External CSS -->
    <link rel="stylesheet" href="css/volunteer_home.css">

</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg shadow-sm">
    <a class="navbar-brand" href="#">Volunteer Panel</a>
    <ul class="navbar-nav ml-auto">
        <li class="nav-item">
            <span class="nav-link">Welcome, <b>${volunteer.name}</b></span>
        </li>
        <li class="nav-item">
            <a class="nav-link btn btn-danger text-white px-3" href="logout">Logout</a>
        </li>
    </ul>
</nav>

<!-- Dashboard Container -->
<div class="container mt-4">

    <div class="text-center mb-4">
        <h2 class="header-title">Volunteer Home Page</h2>
        <p class="text-muted">Manage your assigned tasks and update progress</p>
    </div>

    <div class="row">

        <!-- Profile Card -->
        <div class="col-md-4">
            <div class="card p-3 shadow-sm">
                <h5 class="text-primary">My Profile</h5>
                <hr>
                <p><b>Name:</b> ${volunteer.name}</p>
                <p><b>Mobile:</b> ${volunteer.mobile}</p>
                <p><b>Assigned Area:</b> ${volunteer.assignedArea}</p>
            </div>
        </div>

        <!-- Assigned Tasks -->
        <div class="col-md-8">
            <div class="card p-3 shadow-sm">
                <h5 class="text-primary">Assigned Relief Tasks</h5>
                <hr>

                <c:if test="${empty taskList}">
                    <p class="text-danger">No tasks assigned yet.</p>
                </c:if>

                <c:forEach var="task" items="${taskList}">
                    <div class="task-box border p-3 rounded mb-3 bg-light">
                        <h6><b>Request Type:</b> ${task.type}</h6>
                        <p><b>Location:</b> ${task.location}</p>

                        <p><b>Urgency:</b> 
                            <span class="badge badge-danger">${task.urgency}</span>
                        </p>

                        <p><b>Status:</b> 
                            <span class="task-status text-info">${task.status}</span>
                        </p>

                        <!-- Update Status -->
                        <form method="post" action="updateTaskStatus">
                            <input type="hidden" name="taskId" value="${task.requestId}">

                            <select name="status" class="form-control mb-2" required>
                                <option value="">Select Status</option>
                                <option value="In Progress">In Progress</option>
                                <option value="Completed">Completed</option>
                            </select>

                            <button class="btn btn-success btn-sm">Update Status</button>
                        </form>

                    </div>
                </c:forEach>

            </div>
        </div>
    </div>

    <!-- Map Section -->
    <div class="card p-3 mt-4 shadow-sm">
        <h5 class="text-primary mb-3">My Location Map</h5>
        <div id="map"></div>
    </div>

</div>

<script>
function initMap() {
    var myLocation = { lat: 22.7196, lng: 75.8577 };

    var map = new google.maps.Map(document.getElementById("map"), {
        zoom: 12,
        center: myLocation
    });

    new google.maps.Marker({
        position: myLocation,
        map: map,
        title: "Volunteer Location"
    });
}
window.onload = initMap;
</script>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

</body>
</html>
