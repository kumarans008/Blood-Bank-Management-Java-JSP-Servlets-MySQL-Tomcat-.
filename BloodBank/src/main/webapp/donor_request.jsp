<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    models.User user = (models.User) session.getAttribute("currentUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Donor Request - Blood Bank System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%@ include file="includes/header.jsp" %>

    <div class="donor-form-container">
        <h2>Blood Donation Request Form</h2>
        <form action="DonorRequestServlet" method="post" class="donor-form">

            <label for="name">Full Name</label>
            <input type="text" id="name" name="name" value="<%= user.getName() %>" required>

            <label for="email">Email</label>
            <input type="email" id="email" name="email" value="<%= user.getEmail() %>" required>

            <label for="bloodGroup">Blood Group</label>
            <select id="bloodGroup" name="bloodGroup" required>
                <option value="">-- Select --</option>
                <option value="A+">A+</option>
                <option value="A-">A-</option>
                <option value="B+">B+</option>
                <option value="B-">B-</option>
                <option value="O+">O+</option>
                <option value="O-">O-</option>
                <option value="AB+">AB+</option>
                <option value="AB-">AB-</option>
            </select>

            <label for="phone">Phone Number</label>
            <input type="text" id="phone" name="phone" required pattern="[0-9]{10}" maxlength="10">

            <label for="city">City</label>
            <input type="text" id="city" name="city" required>

            <label for="message">Additional Message (optional)</label>
            <textarea id="message" name="message" rows="4" placeholder="Any additional info..."></textarea>

            <button type="submit" class="btn-submit">Submit Request</button>
        </form>
    </div>

    <%@ include file="includes/footer.jsp" %>
</body>
</html>
