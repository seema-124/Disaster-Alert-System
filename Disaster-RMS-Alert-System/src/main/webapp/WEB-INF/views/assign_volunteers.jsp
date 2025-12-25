<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<div class="container mt-5">
    <div class="card shadow">
        <div class="card-header bg-success text-white">
            <h5>Assign Volunteer to Request #${requestId}</h5>
        </div>
        <div class="card-body">
            <form action="processAssignment" method="post">
                <input type="hidden" name="requestId" value="${requestId}">
                
                <div class="mb-3">
                    <label class="form-label">Select Available Volunteer</label>
                    <select name="volunteerId" class="form-select" required>
                        <option value="">-- Choose Volunteer --</option>
                        <c:forEach var="v" items="${volunteers}">
                            <option value="${v.id}">${v.name} (${v.specialization})</option>
                        </c:forEach>
                    </select>
                </div>
                
                <button type="submit" class="btn btn-success">Confirm Assignment</button>
                <a href="a_home" class="btn btn-secondary">Cancel</a>
            </form>
        </div>
    </div>
</div>

</body>
</html> --%>