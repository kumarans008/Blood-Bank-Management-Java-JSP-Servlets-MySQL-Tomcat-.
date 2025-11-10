<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Error - Blood Bank System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%@ include file="includes/header.jsp" %>

    <div class="message-container error">
        <h2>⚠️ Something Went Wrong!</h2>
        <p>We couldn’t process your request at the moment. Please try again later.</p>
        <a href="donorRequest.jsp" class="btn-home">🔁 Try Again</a>
    </div>

    <%@ include file="includes/footer.jsp" %>
</body>
</html>
