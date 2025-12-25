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
    <link href="css/manage_ngos.css" rel="stylesheet" type="text/css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>

<div class="content">
    <h3>Manage Registered NGOs</h3>
    <table class="table table-hover shadow-sm bg-white mt-3">
        <thead class="table-dark">
            <tr>
                <th>NGO ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Location</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="ngo" items="${ngoList}">
                <tr>
                    <td>${ngo.ngoid}</td>
                    <td>${ngo.name}</td>
                    <td>${ngo.email}</td>
                    <td>${ngo.location}</td>
                    <td>
                        <a href="deleteNgo?id=${ngo.ngoid}" class="btn btn-sm btn-danger" onclick="return confirm('Are you sure?')">Remove</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
    <div class="footer-links">
           <a href="a_home"><i class="fa-solid fa-arrow-left"></i> Back to Home</a>
     </div>
</div>
</body>
</html>