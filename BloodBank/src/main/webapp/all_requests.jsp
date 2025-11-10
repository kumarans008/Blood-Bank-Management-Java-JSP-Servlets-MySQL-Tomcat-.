<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*,models.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Requests - Blood Bank System</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f8f9fa;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 90%;
            margin: 50px auto;
            background: #fff;
            border-radius: 10px;
            padding: 20px 40px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        h2, h3 {
            text-align: center;
            color: #b30000;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }
        th {
            background: #b30000;
            color: white;
            padding: 10px;
        }
        td {
            padding: 10px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        tr:hover {
            background: #f1f1f1;
        }
        .no-data {
            text-align: center;
            color: gray;
            padding: 15px;
        }
    </style>
</head>
<body>
<%@ include file="includes/header.jsp" %>

<div class="container">
    <h2>All Requests List</h2>

    <!-- 🩸 Donor Requests -->
    <h3>Donor Requests</h3>
    <table>
        <tr>
            <th>Name</th>
            <th>Blood Group</th>
            <th>Phone</th>
            <th>Email</th>
            <th>City</th>
        </tr>
        <%
            List<Donor> donorList = (List<Donor>) request.getAttribute("donorList");
            if (donorList != null && !donorList.isEmpty()) {
                for (Donor d : donorList) {
        %>
        <tr>
            <td><%= d.getName() %></td>
            <td><%= d.getBloodGroup() %></td>
            <td><%= d.getContact() %></td>
            <td><%= d.getEmail() %></td>
            <td><%= d.getCity() %></td>
        </tr>
        <%  } } else { %>
        <tr><td colspan="5" class="no-data">No Donor Requests Found</td></tr>
        <% } %>
    </table>

    <br><br>

    <!-- 🧬 Blood Requests -->
    <h3>Blood Requests</h3>
    <table>
        <tr>
            <th>Requester</th>
            <th>Blood Group</th>
            <th>Units</th>
            <th>Hospital</th>
            <th>City</th>
            <th>Phone</th>
            <th>Email</th>
        </tr>
        <%
            List<BloodRequest> bloodList = (List<BloodRequest>) request.getAttribute("bloodList");
            if (bloodList != null && !bloodList.isEmpty()) {
                for (BloodRequest br : bloodList) {
        %>
        <tr>
            <td><%= br.getRequesterName() %></td>
            <td><%= br.getBloodGroup() %></td>
            <td><%= br.getUnits() %></td>
            <td><%= br.getHospital() %></td>
            <td><%= br.getCity() %></td>
            <td><%= br.getPhone() %></td>
            <td><%= br.getEmail() %></td>
        </tr>
        <%  } } else { %>
        <tr><td colspan="7" class="no-data">No Blood Requests Found</td></tr>
        <% } %>
    </table>
</div>

<%@ include file="includes/footer.jsp" %>
</body>
</html>
