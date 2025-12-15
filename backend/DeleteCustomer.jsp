<%@ page import="java.sql.*" %>
<%@ page contentType="application/json;charset=UTF-8" %>
<%
String dbUrl="jdbc:mysql://localhost:3306/user_db";
String dbUser="root";
String dbPass="2409";
String id = request.getParameter("id");
String json="";
Connection conn = null;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection(dbUrl,dbUser,dbPass);
    String check = "SELECT COUNT(*) AS cnt FROM Orders WHERE customer_id=?";
    PreparedStatement psCheck = conn.prepareStatement(check);
    psCheck.setInt(1,Integer.parseInt(id));
    ResultSet rs = psCheck.executeQuery();
    if(rs.next() && rs.getInt("cnt")>0){
        json="{\"status\":\"error\",\"message\":\"Cannot delete customer, orders exist\"}";
    } else {
        String sql="DELETE FROM Customer WHERE id=?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1,Integer.parseInt(id));
        int rows = ps.executeUpdate();
        if(rows>0) json="{\"status\":\"ok\"}";
        else json="{\"status\":\"error\",\"message\":\"Delete failed\"}";
        ps.close();
    }
    rs.close(); psCheck.close();
} catch(Exception e){
    json="{\"status\":\"error\",\"message\":\""+e.getMessage()+"\"}";
} finally { if(conn!=null) try{conn.close();}catch(Exception e){} }
out.print(json);
%>