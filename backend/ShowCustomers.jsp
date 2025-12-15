<%@ page import="java.sql.*" %>
<%
response.setContentType("application/json");
response.setCharacterEncoding("UTF-8");

String dbUrl = "jdbc:mysql://localhost:3306/user_db";
String dbUser = "root";
String dbPass = "2409";  // лучше в env

Connection conn = null;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);

    // подтягиваем название города через LEFT JOIN с таблицей city
    String sql = "select c.id, c.Cname, coalesce(ci.city_name, '') as city_name, c.Cphone " +
                 "from Customer c left join city ci on c.Ccity = ci.id order by c.id";
    Statement st = conn.createStatement();
    ResultSet rs = st.executeQuery(sql);

    StringBuilder sb = new StringBuilder();
    sb.append("[");
    boolean first = true;
    while(rs.next()) {
        if(!first) sb.append(",");
        first = false;

        int id = rs.getInt("id");
        String name = rs.getString("Cname");
        String city_name = rs.getString("city_name");
        String phone = rs.getString("Cphone");

        if(name==null) name="";
        if(city_name==null) city_name="";
        if(phone==null) phone="";

        // escape на случай кавычек
        name = name.replace("\"","\\\"");
        city_name = city_name.replace("\"","\\\"");
        phone = phone.replace("\"","\\\"");

        sb.append("{\"id\":").append(id)
          .append(",\"name\":\"").append(name)
          .append("\",\"city_name\":\"").append(city_name)
          .append("\",\"phone\":\"").append(phone)
          .append("\"}");
    }
    sb.append("]");
    rs.close();
    st.close();
    out.print(sb.toString());
} catch(Exception e) {
    out.print("[{\"id\":0,\"name\":\"error\",\"city_name\":\"\",\"phone\":\""+e.getMessage().replace("\"","\\\"")+"\"}]");
} finally {
    if(conn!=null) try{conn.close();}catch(Exception e){}
}
%>
