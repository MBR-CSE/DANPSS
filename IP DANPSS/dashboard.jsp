<%@ page import="java.sql.*" %>

<%
if(session.getAttribute("student_id") == null) {
    response.sendRedirect("login.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
</head>
<body>

<h2 style="text-align:center;">Available Jobs</h2>

<table border="1">
<tr>
    <th>Title</th>
    <th>Company</th>
    <th>Apply</th>
</tr>

<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/danpss",
        "root",
        "password"
    );

    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM job");

    while(rs.next()) {
%>

<tr>
    <td><%= rs.getString("title") %></td>
    <td><%= rs.getString("company") %></td>

    <td>
        <form action="apply.jsp" method="post">
            <input type="hidden" name="job_id" value="<%= rs.getInt("job_id") %>">
            <button type="submit">Apply</button>
        </form>
    </td>
</tr>

<%
    }
} catch(Exception e) {
    out.println(e);
}
%>

</table>

</body>
</html>