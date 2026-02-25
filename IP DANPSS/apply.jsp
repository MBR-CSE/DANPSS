<%@ page import="java.sql.*" %>

<%
int student_id = (int)session.getAttribute("student_id");
int job_id = Integer.parseInt(request.getParameter("job_id"));

try {
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/danpss",
        "root",
        "password"
    );

    String query = "INSERT INTO application(student_id, job_id, status) VALUES(?,?,?)";

    PreparedStatement ps = con.prepareStatement(query);
    ps.setInt(1, student_id);
    ps.setInt(2, job_id);
    ps.setString(3, "Applied");

    ps.executeUpdate();

    response.sendRedirect("dashboard.jsp");

} catch(Exception e) {
    out.println(e);
}
%>