<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Login - Blood Bank</title>
  <link rel="stylesheet" href="css/form.css">
</head>
<body>
  <div class="form-container">
    <h2>Login</h2>

    <%
      String registered = request.getParameter("registered");
      String error = (String) request.getAttribute("error");
    %>

    <% if ("true".equals(registered)) { %>
      <div style="color:green">Registration successful. Please login.</div>
    <% } %>

    <% if (error != null) { %>
      <div style="color:red"><%= error %></div>
    <% } %>

    <form method="post" action="login">
      <label>Email:</label>
      <input type="email" name="email" required>

      <label>Password:</label>
      <input type="password" name="password" required>

      <button type="submit">Login</button>
    </form>

    <p>New user? <a href="register.jsp">Sign up here</a></p>
  </div>
</body>
</html>
