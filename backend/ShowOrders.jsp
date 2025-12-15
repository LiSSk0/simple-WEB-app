<%@ page import="java.sql.*" %>
<%
response.setContentType("application/json");
response.setCharacterEncoding("UTF-8");

String dbUrl = "jdbc:mysql://localhost:3306/user_db";
String dbUser = "root";
String dbPass = "2409";  // лучше в env

Class.forName("com.mysql.cj.jdbc.Driver");
Connection conn = null;

try {
    conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);

    String sql = "select o.id, o.customer_id, coalesce(c.Cname, '') AS customer_name, o.product, o.amount " +
                 "from Orders o left join Customer c on o.customer_id = c.id order by o.id";
    Statement st = conn.createStatement();
    ResultSet rs = st.executeQuery(sql);

    StringBuilder sb = new StringBuilder();
    sb.append("[");
    boolean first = true;
    while (rs.next()) {
        if (!first) sb.append(",");
        first = false;
        int id = rs.getInt("id");
        int customerId = rs.getInt("customer_id");
        String customerName = rs.getString("customer_name");
        String product = rs.getString("product");
        int amount = rs.getInt("amount");
        if (customerName == null) customerName = "";
        if (product == null) product = "";
        customerName = customerName.replace("\"","\\\"");
        product = product.replace("\"","\\\"");
        sb.append("{");
        sb.append("\"id\":").append(id).append(",");
        sb.append("\"customer_id\":").append(customerId).append(",");
        sb.append("\"customer_name\":\"").append(customerName).append("\",");
        sb.append("\"product\":\"").append(product).append("\",");
        sb.append("\"amount\":").append(amount);
        sb.append("}");
    }
    sb.append("]");
    rs.close();
    st.close();

    out.print(sb.toString());
} catch (Exception e) {
    out.print("[{\"id\":0,\"error\":\"" + e.getMessage().replace("\"","\\\"") + "\"}]");
} finally {
    if (conn != null) try { conn.close(); } catch(Exception e){}
}
%>