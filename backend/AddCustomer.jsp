<%@ page import="java.sql.*" %>
<%@ page contentType="application/json;charset=UTF-8" %>
<%
String dbUrl = "jdbc:mysql://localhost:3306/user_db";
String dbUser = "root";
String dbPass = "2409";  // лучше через env, но мы решили не усложнять

Connection conn = null;
String json = "";

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);

    String name = request.getParameter("Cname");
    String city = request.getParameter("Ccity");
    String phone = request.getParameter("Cphone");

    if (name == null || name.trim().isEmpty()) {  // проверка, что cname введено
        json = "{\"status\":\"error\",\"message\":\"Cname is required\"}";
    } else {
        String sql = "insert into Customer (Cname, Ccity, Cphone) values (?, ?, ?)";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, name.trim());
        ps.setInt(2, city != null && !city.isEmpty() ? Integer.parseInt(city) : 0);
        ps.setString(3, phone != null ? phone.trim() : "");
        int rows = ps.executeUpdate();
        ps.close();

        if (rows > 0) {
            json = "{\"status\":\"ok\",\"added\":true}";
        } else {
            json = "{\"status\":\"error\",\"message\":\"insert failed\"}";
        }
    }
} catch(Exception e) {
    json = "{\"status\":\"error\",\"message\":\"" + e.getMessage().replace("\"","\\\"") + "\"}";
} finally {
    if(conn != null) try{ conn.close(); } catch(Exception e){}
}

out.print(json);
%>