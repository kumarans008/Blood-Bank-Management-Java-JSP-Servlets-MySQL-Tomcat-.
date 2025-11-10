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
    <title>Blood Request - Blood Bank System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%@ include file="includes/header.jsp" %>

    <div class="form-container">
        <h2>Request for Blood</h2>
        <form action="BloodRequestServlet" method="post" class="donor-form">
            
            <label for="requesterName">Full Name</label>
            <input type="text" id="requesterName" name="requesterName" value="<%= user.getName() %>" required>

            <label for="email">Email</label>
            <input type="email" id="email" name="email" value="<%= user.getEmail() %>" required>

            <label for="phone">Phone Number</label>
            <input type="text" id="phone" name="phone" required pattern="[0-9]{10}" maxlength="10">

            <label for="bloodGroup">Blood Group Needed</label>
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

            <label for="units">Required Units</label>
            <input type="number" id="units" name="units" min="1" required>

            <label for="hospital">Hospital Name</label>
            <input type="text" id="hospital" name="hospital" required>

            <label for="city">City</label>
            <input type="text" id="city" name="city" required>

            <label for="message">Additional Message (optional)</label>
            <textarea id="message" name="message" rows="4"></textarea>

            <button type="submit" class="btn-submit">Submit Request</button>
        </form>
    </div>

    <%@ include file="includes/footer.jsp" %>
</body>
</html>
