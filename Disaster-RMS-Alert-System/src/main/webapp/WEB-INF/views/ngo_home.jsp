<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NGO Dashboard | Disaster Management</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link href="css/ngo_home1.css" rel="stylesheet" type="text/css" />
</head>
<body>

    <header class="top-nav d-flex justify-content-between align-items-center">
    <div class="logo d-flex align-items-center">
    <i class="fa fa-hand-holding-heart"></i> 
    <span style="margin-left: 15px; letter-spacing: 1px;">NGO Relief Portal</span>
</div>
    <div class="user-info d-flex align-items-center">
        <div class="user-details mr-3 text-right">
            <small class="d-block text-light" style="opacity: 0.8;">Authorized NGO</small>
            <span class="font-weight-bold">${ngo.name}</span>
        </div>
        <a class="btn btn-danger btn-sm px-3" href="ngo_login_reg">
            <i class="fa fa-sign-out-alt"></i> Logout
        </a>
    </div>
</header>

   <aside class="sidebar">
    <div class="sidebar-header">
        <i class="fa fa-shield-alt"></i> Control Panel
    </div>
    <ul>
        <li onclick="showSection('overviewSection')" id="li-overview" class="active">
            <i class="fa fa-chart-line"></i> <span>Overview</span>
        </li>
        <li onclick="showSection('volunteersSection')" id="li-volunteers">
            <i class="fa fa-users-cog"></i> <span>Field Volunteers</span>
        </li>
        <li onclick="showSection('inventorySection')" id="li-inventory">
            <i class="fa fa-boxes"></i> <span>Inventory</span>
        </li>
    </ul>
</aside>

    <main class="content">

        <div id="overviewSection" class="section">
            <section class="welcome-banner">
                <h1>Disaster Control Center</h1>
                <p>Coordinate emergency relief by assigning verified volunteers.</p>
            </section>

            <section class="section-title mb-4">
                <h2><i class="fa fa-clock text-danger"></i> Pending Emergency Requests</h2>
            </section>

            <div class="card-grid">
                <c:choose>
                    <c:when test="${empty requests}">
                        <div class="alert alert-info w-100 shadow-sm">No pending requests at the moment.</div>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="req" items="${requests}">
						    <div class="help-card ${req.type == 'SOS Emergency' ? 'sos-card' : ''}">
						        
						        <div class="d-flex justify-content-between align-items-center">
						            <h5 class="${req.type == 'SOS Emergency' ? 'text-danger' : 'text-primary'} font-weight-bold">
						                ${req.type}
						            </h5>
						            <c:if test="${req.type == 'SOS Emergency'}">
						                <span class="badge badge-danger blink">HIGH PRIORITY</span>
						            </c:if>
						        </div>
						        
						        <hr>
						        <p><strong>Location:</strong> ${req.location}</p>
						        <p class="small text-muted">${req.desEmg}</p>
						
						        <c:if test="${req.type == 'SOS Emergency'}">
						            <a href="https://www.google.com/maps/search/?api=1&query=${req.location}" 
						               target="_blank" class="btn btn-dark btn-sm btn-block mb-2">
						                <i class="fa fa-map-marker-alt"></i> Locate on Google Maps
						            </a>
						        </c:if>
						
						        <form action="assignVolunteer" method="post" class="mt-auto">
						            <input type="hidden" name="requestId" value="${req.requestid}">
						            <select name="vId" class="form-control form-control-sm mb-2" required>
						                <option value="">-- Assign Volunteer --</option>
						                <c:forEach var="vol" items="${volunteers}">
						                    <option value="${vol.volunteerId}">${vol.name} (${vol.location})</option>
						                </c:forEach>
						            </select>
						            <button type="submit" class="btn btn-assign btn-block btn-sm">Assign Now</button>
						        </form>
						    </div>
						</c:forEach>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <div id="volunteersSection" class="section hidden">
            <h2 class="mb-4 text-primary"><i class="fa fa-users"></i> Field Volunteers List</h2>
            <table class="table table-bordered table-hover bg-white shadow-sm">
                <thead class="thead-dark">
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Location</th>
                        <th>Contact</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="v" items="${volunteers}">
                        <tr>
                            <td>${v.volunteerId}</td>
                            <td>${v.name}</td>
                            <td>${v.location}</td>
                            <td>${v.phone}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <div id="inventorySection" class="section hidden">
            <h2 class="mb-4 text-warning"><i class="fa fa-boxes-stacked"></i> Resource Inventory</h2>
            <div class="row">
                <div class="col-md-4">
                    <div class="resource-card p-4 bg-white shadow-sm border-warning">
                        <i class="fa fa-hamburger fa-2x text-warning"></i>
                        <h5>Food Supplies</h5>
                        <p class="h3">120 Units</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="resource-card p-4 bg-white shadow-sm border-danger">
                        <i class="fa fa-first-aid fa-2x text-danger"></i>
                        <h5>Medical Kits</h5>
                        <p class="h3">45 Kits</p>
                    </div>
                </div>
            </div>
        </div>

    </main>

    <script>
        function showSection(sectionId) {
            // Sabhi sections hide karo
            document.querySelectorAll('.section').forEach(sec => {
                sec.classList.add('hidden');
            });
            // Targeted section show karo
            document.getElementById(sectionId).classList.remove('hidden');

            // Sidebar links ka active class update karo
            document.querySelectorAll('.sidebar li').forEach(li => {
                li.classList.remove('active');
            });
            // Clicked li ko active banao (logic based on ID)
            if(sectionId === 'overviewSection') document.getElementById('li-overview').classList.add('active');
            if(sectionId === 'volunteersSection') document.getElementById('li-volunteers').classList.add('active');
            if(sectionId === 'inventorySection') document.getElementById('li-inventory').classList.add('active');
        }
    </script>

</body>
</html>