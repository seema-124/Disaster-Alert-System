<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Volunteers Manage</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link href="css/manage_volunteer1.css" rel="stylesheet" type="text/css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css">
</head>
<body>
	
<div class="content">
    <h3>Manage Volunteers</h3>
    <table id="volTable" class="table table-hover shadow-sm bg-white mt-3">
        <thead class="table-success">
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Contact</th>
                <th>Skills</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="v" items="${volunteerList}">
                <tr>
                    <td>${v.volunteerId}</td>
                    <td>${v.name}</td>
                    <td>${v.phone}</td>
                    <td>${v.skills}</td>
                    <td><span class="badge bg-info">Active</span></td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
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