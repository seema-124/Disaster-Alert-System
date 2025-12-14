<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Disaster Resource Management</title>

    <!-- Bootstrap -->
    <link rel="stylesheet" 
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

    <!-- Font Awesome -->
    <link rel="stylesheet" 
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        body{
            background:#f3f5f9;
        }
        .sidebar{
            width:260px;
            background:#343a40;
            height:100vh;
            position:fixed;
            padding-top:20px;
        }
        .sidebar a{
            color:white;
            padding:13px;
            display:block;
            text-decoration:none;
            font-size:16px;
        }
        .sidebar a:hover{
            background:#495057;
            transition:0.3s;
        }
        .content{
            margin-left:270px;
            padding:20px;
        }
        .card{
            border-radius:15px;
        }
        .profile-icon-container {
		    display: flex;
		    justify-content: center; 
		    align-items: center; 
		    height: 150px; 
		    width: 100%;
		}
		
		#defaultIcon {
		    font-size: 100px; 
		    color: #007bff;
		}
    </style>
</head>

<body>

<!-- Sidebar -->
<div class="sidebar">
	
    <div class="profile-icon-container">
    <i id="defaultIcon" class="fas fa-user-circle"></i>
	</div>
    <h4 class="text-center text-white mb-4">Admin Panel</h4>
    
    <a href="admin_dashboard.jsp"><i class="fa fa-home"></i> Dashboard</a>
    <a href="manage_ngos.jsp"><i class="fa fa-handshake-angle"></i> Manage NGOs</a>
    <a href="manage_volunteers.jsp"><i class="fa fa-users"></i> Manage Volunteers</a>
    <a href="manage_resources.jsp"><i class="fa fa-box"></i> Manage Resources</a>
    <a href="view_help_requests.jsp"><i class="fa fa-bell"></i> Help Requests</a>
    <a href="a_login"><i class="fa fa-sign-out-alt"></i> Logout</a>
</div>

<!-- Main Content -->
<div class="content">
    <h2 class="mb-4">Welcome, Admin</h2>

    <div class="row">

        <!-- NGOs -->
        <div class="col-md-4 mb-4">
            <div class="card shadow p-3">
                <div class="d-flex justify-content-between">
                    <h5>Total NGOs</h5>
                    <i class="fa fa-handshake-angle fa-2x text-primary"></i>
                </div>
                <h3 class="mt-3">
                    <%-- Example dynamic data --%>
                    <%= (request.getAttribute("ngos") != null) ? request.getAttribute("ngos") : "12" %>
                </h3>
            </div>
        </div>

        <!-- Volunteers -->
        <div class="col-md-4 mb-4">
            <div class="card shadow p-3">
                <div class="d-flex justify-content-between">
                    <h5>Total Volunteers</h5>
                    <i class="fa fa-users fa-2x text-success"></i>
                </div>
                <h3 class="mt-3">
                    <%= (request.getAttribute("volunteers") != null) ? request.getAttribute("volunteers") : "34" %>
                </h3>
            </div>
        </div>

        <!-- Active Help Requests -->
        <div class="col-md-4 mb-4">
            <div class="card shadow p-3">
                <div class="d-flex justify-content-between">
                    <h5>Active Help Requests</h5>
                    <i class="fa fa-bell fa-2x text-danger"></i>
                </div>
                <h3 class="mt-3">
                    <%= (request.getAttribute("requests") != null) ? request.getAttribute("requests") : "8" %>
                </h3>
            </div>
        </div>
    </div>

    <!-- Table: Latest Help Requests -->
    <div class="card shadow mt-4">
        <div class="card-header bg-primary text-white">
            <h5 class="mb-0">Latest Help Requests</h5>
        </div>

        <div class="card-body">
            <table class="table table-striped">
                <thead>
                    <tr>
                        <th>Request ID</th>
                        <th>Citizen Name</th>
                        <th>Location</th>
                        <th>Urgency</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%-- Example static sample rows, replace with DB data --%>
                    <tr>
                        <td>REQ123</td>
                        <td>Ravi Kumar</td>
                        <td>Indore, MP</td>
                        <td>High</td>
                        <td>Pending</td>
                        <td><a href="#" class="btn btn-sm btn-success">Assign</a></td>
                    </tr>

                    <tr>
                        <td>REQ456</td>
                        <td>Priya Sharma</td>
                        <td>Bhopal, MP</td>
                        <td>Medium</td>
                        <td>In Progress</td>
                        <td><a href="#" class="btn btn-sm btn-primary">View</a></td>
                    </tr>

                </tbody>
            </table>
        </div>
    </div>

</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
