<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    models.User user = (models.User) session.getAttribute("currentUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String userEmail = user.getEmail();
    String userName = user.getName();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home - Blood Bank System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%@ include file="includes/header.jsp" %>

    <div class="container">
        <h2>Welcome, <%= userName %> 👋</h2>
        <p>We appreciate your support in saving lives through blood donation!</p>

        <div class="banner">
            <img src="image/blood-donation.jpg" alt="Blood Donation" class="banner-img">
            <div class="banner-text">
                <h3>"A single pint can save three lives — a single gesture can create a million smiles."</h3>
                <p>Join us in making a difference. Every drop counts.</p>
            </div>
        </div>

        <div class="menu">
            <a href="about.jsp">About Us</a>
            <a href="donor_request.jsp">Donor Request</a>
            <a href="blood_request.jsp">Blood Request</a>
            <a href="inventory.jsp">Inventory</a>
            <a href="AllRequestServlet">Request List</a>
            <a href="contact.jsp">Contact Us</a>
            <a href="logout.jsp" class="logout">Logout</a>
        </div>

        <section class="info-section">
            <h2>🩸 Importance of Blood Donation</h2>
            <p>
                Donating blood not only saves lives but also helps the donor maintain good health. 
                It stimulates the production of new blood cells and helps balance iron levels in the body. 
                Regular donations can reduce the risk of heart disease and certain types of cancer.
            </p>
        </section>

        <section class="tips-section">
            <h2>🍎 Foods That Help Improve Blood Cell Count</h2>
            <ul>
                <li><strong>Iron-rich foods:</strong> Spinach, red meat, lentils, and raisins.</li>
                <li><strong>Vitamin B12:</strong> Eggs, milk, fish, and chicken.</li>
                <li><strong>Folate sources:</strong> Green leafy vegetables, beans, and citrus fruits.</li>
                <li><strong>Vitamin C:</strong> Oranges, tomatoes, and strawberries help absorb iron.</li>
                <li><strong>Beetroot:</strong> Great natural booster for red blood cell production.</li>
            </ul>
        </section>
    </div>

    <%@ include file="includes/footer.jsp" %>
</body>
</html>
