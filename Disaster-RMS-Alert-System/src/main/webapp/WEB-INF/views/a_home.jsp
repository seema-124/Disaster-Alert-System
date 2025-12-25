<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link href="css/a_home.css" rel="stylesheet" type="text/css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>

<div class="sidebar">
    <div class="profile-icon-container">
        <i id="defaultIcon" class="fas fa-user-circle"></i>
    </div>
    <h4 class="text-center text-white mb-4">Admin Panel</h4>
    <a href="a_home"><i class="fa fa-home"></i> Dashboard</a>
	<a href="manage_ngos"><i class="fa fa-handshake-angle"></i> Manage NGOs</a>
	<a href="manage_volunteers"><i class="fa fa-users"></i> Manage Volunteers</a>
    <a href="a_login"><i class="fa fa-sign-out-alt"></i> Logout</a>
</div>

<div class="content">
    <h2 class="mb-4">Welcome, Admin</h2>

    <div class="row">
        <div class="col-md-4 mb-4">
            <div class="card shadow p-3 border-0">
                <div class="d-flex justify-content-between">
                    <h5 class="text-muted">Total NGOs</h5>
                    <i class="fa fa-handshake-angle fa-2x text-primary"></i>
                </div>
                <h3 class="mt-2">${ngos != null ? ngos : 0}</h3>
            </div>
        </div>
        <div class="col-md-4 mb-4">
            <div class="card shadow p-3 border-0">
                <div class="d-flex justify-content-between">
                    <h5 class="text-muted">Total Volunteers</h5>
                    <i class="fa fa-users fa-2x text-success"></i>
                </div>
                <h3 class="mt-2">${volunteers != null ? volunteers : 0}</h3>
            </div>
        </div>
        <div class="col-md-4 mb-4">
            <div class="card shadow p-3 border-0">
                <div class="d-flex justify-content-between">
                    <h5 class="text-muted">Active Alerts</h5>
                    <i class="fa fa-bell fa-2x text-danger"></i>
                </div>
                <h3 class="mt-2">${requestsCount != null ? requestsCount : 0}</h3>
            </div>
        </div>
    </div>

    <div class="card shadow mt-4 border-0">
        <div class="card-header bg-primary text-white py-3">
            <h5 class="mb-0"><i class="fas fa-list-ul me-2"></i>Latest Help Requests</h5>
        </div>
        <div class="card-body">
            <table class="table table-hover align-middle">
                <thead class="table-light">
                    <tr>
                        <th>ID</th>
                        <th>Citizen</th>
                        <th>Location</th>
                        <th>Urgency</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${not empty latestRequests}">
                            <c:forEach var="req" items="${latestRequests}">
							    <tr>
							        <td><strong>#${req.requestid}</strong></td> <td>${req.type}</td> <td><i class="fas fa-map-marker-alt text-muted me-1"></i> ${req.location}</td> <td>
							            <span class="badge ${req.urgency == 'High' ? 'bg-danger' : 'bg-warning text-dark'}">
							                ${req.urgency}
							            </span>
							        </td>
							        <td>
									    <c:choose>
									        <%-- Only show Assign button if the status is exactly 'pending' --%>
									        <c:when test="${req.status == 'pending'}">
									            <a href="assignTask?id=${req.requestid}" class="btn btn-sm btn-success">Assign</a>
									        </c:when>
									        <%-- If already assigned, show the Volunteer ID instead --%>
									        <c:otherwise>
									            <span class="badge bg-secondary">Assigned (ID: ${req.volunteerId})</span>
									        </c:otherwise>
									    </c:choose>
									</td>
							    </tr>
							</c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="6" class="text-center py-4 text-muted">No active help requests found.</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>