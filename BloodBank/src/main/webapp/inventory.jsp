<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.BloodInventoryDAO,models.Inventory,java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Blood Inventory - Blood Bank System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<%@ include file="includes/header.jsp" %>

<div class="container">
    <h2>Blood Bank Inventory</h2>

    <table border="1" cellpadding="10" cellspacing="0">
        <tr>
            <th>Blood Group</th>
            <th>Available Units</th>
            <th>Actions</th>
        </tr>
        <%
            BloodInventoryDAO dao = new BloodInventoryDAO();
            List<Inventory> list = dao.getAllInventory();
            for (Inventory b : list) {
        %>
        <tr>
            <td><%= b.getBloodGroup() %></td>
            <td><%= b.getUnits() %></td>
            <td>
                <form action="UpdateInventoryServlet" method="post" style="display:inline;">
                    <input type="hidden" name="bloodGroup" value="<%= b.getBloodGroup() %>">
                    <input type="hidden" name="action" value="increment">
                    <button type="submit">+</button>
                </form>

                <form action="UpdateInventoryServlet" method="post" style="display:inline;">
                    <input type="hidden" name="bloodGroup" value="<%= b.getBloodGroup() %>">
                    <input type="hidden" name="action" value="decrement">
                    <button type="submit">-</button>
                </form>
            </td>
        </tr>
        <% } %>
    </table>
</div>

<%@ include file="includes/footer.jsp" %>
</body>
</html>
