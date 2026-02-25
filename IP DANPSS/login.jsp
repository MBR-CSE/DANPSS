<%@ page import="java.sql.*" %>

<%
if(request.getMethod().equalsIgnoreCase("POST")) {

    String email = request.getParameter("email");
    String password = request.getParameter("password");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/danpss",
            "root",
            "password"
        );

        String query = "SELECT * FROM student WHERE email=? AND password=?";

        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, email);
        ps.setString(2, password);

        ResultSet rs = ps.executeQuery();

        if(rs.next()) {
            session.setAttribute("student_id", rs.getInt("student_id"));
            response.sendRedirect("dashboard.jsp");
        } else {
            out.println("<p style='color:red;text-align:center;'>Invalid Login</p>");
        }

    } catch(Exception e) {
        out.println(e);
    }
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <link rel="stylesheet" href="styles.css">
    <script src="script.js"></script>
</head>
<body>

<form method="post" onsubmit="return validateLogin()">
    <h2>Login</h2>

    <input type="email" name="email" id="email" placeholder="Email" required>

    <input type="password" name="password" placeholder="Password" required>

    <button type="submit">Login</button>
</form>

</body>
</html>