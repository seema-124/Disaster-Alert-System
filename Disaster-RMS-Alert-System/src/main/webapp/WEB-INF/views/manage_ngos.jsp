<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>NGOs Manage</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link href="css/manage_ngo1.css" rel="stylesheet" type="text/css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css">
</head>
<body>
<div class="content">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="fw-bold text-dark">Manage Registered NGOs</h2>
        <button class="btn btn-primary shadow-sm"><i class="fas fa-plus me-2"></i>Add New NGO</button>
    </div>

    <div class="card shadow-sm border-0 overflow-hidden">
        <div class="card-header bg-white py-3 border-bottom">
            <h5 class="mb-0 text-muted"><i class="fas fa-university me-2"></i>NGO Directory</h5>
        </div>
        <div class="table-responsive px">
            <table id="ngoTable" class="table table-hover align-middle mb-0">
                <thead class="bg-light">
                    <tr>
                        <th class="ps-4">NGO ID</th>
                        <th>Organization Name</th>
                        <th>Email Address</th>
                        <th>Primary Location</th>
                        <th class="text-center">Status</th>
                        <th class="text-center">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="ngo" items="${ngoList}">
                        <tr>
                            <td class="ps-4"><strong>#${ngo.ngoid}</strong></td>
                            <td>
                                <div class="d-flex align-items-center">
                                    <span class="fw-semibold">${ngo.name}</span>
                                </div>
                            </td>
                            <td class="text-muted">${ngo.email}</td>
                            <td><i class="fas fa-map-marker-alt text-danger me-1"></i> ${ngo.location}</td>
                            <td class="text-center">${ngo.status}
                            		<c:if test="${ngo.status == 'PENDING'}">
								        <a href="approveNgo?id=${ngo.ngoid}" class="btn btn-sm btn-success">Approve</a>
								    </c:if></td>
							<td>						    
								<a href="deleteNgo?id=${ngo.ngoid}" class="btn btn-sm btn-danger" onclick="return confirm('Remove this NGO from the system?')">Delete</a>
							</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
    <div class="footer-links">

<a href="a_home"><i class="fa-solid fa-arrow-left"></i> Back to Home</a>

</div>
</div>
</body>

<script src="https://code.jquery.com/jquery-3.7.0.js"></script>

<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/dataTables.bootstrap5.min.js"></script>

<script src="js/manage.js"></script>

</html>