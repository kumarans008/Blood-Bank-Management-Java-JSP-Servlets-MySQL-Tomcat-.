<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Register - Blood Bank</title>
  <link rel="stylesheet" href="css/form.css">
</head>
<body>
  <div class="form-container">
    <h2>Register</h2>

    <c:if test="${not empty error}">
      <div style="color:red">${error}</div>
    </c:if>

    <form method="post" action="register">
      <label>Name:</label>
      <input type="text" name="name" required>

      <label>Email:</label>
      <input type="email" name="email" required>

      <label>Password:</label>
      <input type="password" name="password" required>

      <button type="submit">Sign Up</button>
    </form>

    <p>Already registered? <a href="login.jsp">Login here</a></p>
  </div>
</body>
</html>
