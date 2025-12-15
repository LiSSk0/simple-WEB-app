<%@ page import="java.sql.*" %>
<%@ page contentType="application/json;charset=UTF-8" %>
<%
String dbUrl = "jdbc:mysql://localhost:3306/user_db";
String dbUser = "root";
String dbPass = "2409";

Connection conn = null;
String json = "";

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);

    String customerId = request.getParameter("customer_id");
    String product = request.getParameter("product");
    String amount = request.getParameter("amount");

    if (customerId == null || product == null || amount == null) {
        json = "{\"status\":\"error\",\"message\":\"missing parameters\"}";
    } else {
        int amt = Integer.parseInt(amount);
        if(amt <= 0){
            json = "{\"status\":\"error\",\"message\":\"Amount must be greater than 0\"}";
        } else {
            String sql = "INSERT INTO Orders (customer_id, product, amount) VALUES (?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(customerId));
            ps.setString(2, product.trim());
            ps.setInt(3, amt);
            int rows = ps.executeUpdate();
            ps.close();

            if (rows > 0) {
                json = "{\"status\":\"ok\"}";
            } else {
                json = "{\"status\":\"error\",\"message\":\"insert failed\"}";
            }
        }
    }
} catch(Exception e) {
    json = "{\"status\":\"error\",\"message\":\"" + e.getMessage().replace("\"","\\\"") + "\"}";
} finally {
    if(conn != null) try{ conn.close(); } catch(Exception e){}
}

out.print(json);
%>