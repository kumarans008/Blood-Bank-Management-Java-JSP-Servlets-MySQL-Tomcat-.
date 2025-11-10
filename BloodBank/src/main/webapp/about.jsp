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
    <title>About Us - Blood Bank System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%@ include file="includes/header.jsp" %>

    <div class="about-container">
        <h2>About Us</h2>
        <p>
            The <strong>Blood Bank Management System</strong> is a web-based platform designed to bridge the gap
            between <em>blood donors</em> and <em>recipients</em>. Our mission is to ensure that every drop of blood
            reaches the person who needs it most, at the right time.
        </p>
        <p>
            This system allows hospitals, individuals, and volunteers to request and donate blood seamlessly.
            By maintaining a real-time database of donors and available blood units, we help save lives more efficiently.
        </p>

        <div class="about-section">
            <h3>Our Mission</h3>
            <ul>
                <li>Promote voluntary blood donation</li>
                <li>Ensure timely availability of blood to patients</li>
                <li>Maintain transparent inventory management</li>
                <li>Connect donors and recipients through technology</li>
            </ul>
        </div>

        <div class="about-team">
            <h3>Our Team</h3>
            <p>
                This project was created by a group of passionate developers and students dedicated to improving
                healthcare accessibility using technology. Together, we believe that technology can make
                blood donation smarter, faster, and more humane.
            </p>
        </div>
    </div>

    <%@ include file="includes/footer.jsp" %>
</body>
</html>
