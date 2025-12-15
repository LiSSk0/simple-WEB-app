<%@ page import="java.sql.*" %>
<%@ page contentType="application/json;charset=UTF-8" %>
<%
String dbUrl = "jdbc:mysql://localhost:3306/user_db";
String dbUser = "root";
String dbPass = "2409";  // по-хорошему должно быть в .env, но мы решили не заморачиваться
String cityName = request.getParameter("name");

Connection conn = null;
String json = "";
try {
    if (cityName == null || cityName.trim().isEmpty()){
        json="{\"status\":\"error\",\"message\":\"City name required\"}";
    } else {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn=DriverManager.getConnection(dbUrl, dbUser, dbPass);
        String sql="insert into city(city_name) values(?)";
        PreparedStatement ps=conn.prepareStatement(sql,Statement.RETURN_GENERATED_KEYS);
        ps.setString(1, cityName.trim());
        int rows=ps.executeUpdate();
        if (rows > 0){
            ResultSet keys=ps.getGeneratedKeys();
            int newId=0;
            if(keys.next()) newId=keys.getInt(1);
            keys.close();
            json="{\"status\":\"ok\",\"id\":"+newId+",\"city_name\":\""+cityName.trim()+"\"}";
        } else json="{\"status\":\"error\",\"message\":\"Insert failed\"}";
        ps.close();
    }
} catch(Exception e){ json="{\"status\":\"error\",\"message\":\""+e.getMessage().replace("\"","\\\"")+"\"}"; }
finally{ if(conn!=null) try{conn.close();} catch(Exception e){} }
out.print(json);
%>
