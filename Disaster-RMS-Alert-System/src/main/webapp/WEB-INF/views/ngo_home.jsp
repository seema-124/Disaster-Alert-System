<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NGO Disaster Dashboard</title>
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" 
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link href="css/ngo_home.css" rel="stylesheet" type="text/css" />
</head>
<body>

    <!-- TOP NAVBAR -->
    <header class="top-nav">
        <div class="logo">NGO Disaster Portal</div>
        <ul class="navbar-nav ml-auto">
        <li class="nav-item">
            <a class="nav-link btn btn-danger text-white px-4 mx-2" href="ngo_login_reg">Logout</a>
        </li>
    </ul>
    </header>

    <!-- LEFT SIDEBAR -->
    <aside class="sidebar">
        <ul>
            <li class="active"><i class="fa fa-chart-line"></i> Dashboard</li>
            <li><i class="fa fa-users"></i> Volunteers</li>
            <li><i class="fa fa-box"></i> Resources</li>
            <li><i class="fa fa-bell"></i> Alerts</li>
            <li><i class="fa fa-hand-holding-heart"></i> Help Requests</li>
        </ul>
    </aside>

    <!-- MAIN CONTENT -->
    <main class="content">

        <!-- Welcome Banner -->
        <section class="welcome-banner">
            <div class="welcome-text">
                <h1>Welcome, NGO Team</h1>
                <p>Manage Resources • Track Volunteers • Respond Faster</p>
            </div>
        </section>

        <!-- Live Alerts -->
        <section class="section-title">
            <h2><i class="fa fa-triangle-exclamation"></i> Live Disaster Alerts</h2>
        </section>

        <div class="card-grid">
            <div class="card alert-card red">
                <h3>Flood Warning</h3>
                <p><strong>Area:</strong> Indore</p>
                <p><strong>Severity:</strong> High</p>
            </div>

            <div class="card alert-card yellow">
                <h3>Earthquake Tremor</h3>
                <p><strong>Area:</strong> Bhopal</p>
                <p><strong>Severity:</strong> Medium</p>
            </div>
        </div>

        <!-- Resources Section -->
        <section class="section-title">
            <h2><i class="fa fa-boxes-stacked"></i> Available Resources</h2>
        </section>

        <div class="card-grid">
            <div class="card">
                <h3>Food Packets</h3>
                <p><strong>Quantity:</strong> 120</p>
                <p><strong>Status:</strong> Available</p>
            </div>

            <div class="card">
                <h3>Medical Kits</h3>
                <p><strong>Quantity:</strong> 80</p>
                <p><strong>Status:</strong> Low Stock</p>
            </div>
        </div>

        <!-- Volunteers Section -->
        <section class="section-title">
            <h2><i class="fa fa-user-friends"></i> Volunteers</h2>
        </section>

        <div class="card-grid">
            <div class="card">
                <h3>Rohit Sharma</h3>
                <p>Location: Indore</p>
                <p>Status: Active</p>
            </div>

            <div class="card">
                <h3>Anjali Verma</h3>
                <p>Location: Ujjain</p>
                <p>Status: Assigned</p>
            </div>
        </div>

    </main>

</body>
</html>
