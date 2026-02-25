<%@ page import="java.sql.*" %>

<%
if(request.getMethod().equalsIgnoreCase("POST")) {

    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String password = request.getParameter("password");
    String skills = request.getParameter("skills");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/danpss",
            "root",
            "password"
        );

        String query = "INSERT INTO student(name,email,password,skills) VALUES(?,?,?,?)";

        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, name);
        ps.setString(2, email);
        ps.setString(3, password);
        ps.setString(4, skills);

        ps.executeUpdate();

        response.sendRedirect("login.jsp");

    } catch(Exception e) {
        out.println(e);
    }
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
    <link rel="stylesheet" href="styles.css">
    <script src="script.js"></script>
</head>
<body>

<form method="post" onsubmit="return validateRegister()">
    <h2>Register</h2>

    <input type="text" name="name" placeholder="Name" required>

    <input type="email" name="email" id="email" placeholder="Email" required>

    <input type="password" name="password" id="password" placeholder="Password" required>

    <input type="text" name="skills" placeholder="Skills">

    <button type="submit">Register</button>
</form>

</body>
</html>