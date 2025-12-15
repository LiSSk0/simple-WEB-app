<%@ page import="java.sql.*" %>
<%
response.setContentType("application/json");
response.setCharacterEncoding("UTF-8");
String dbUrl="jdbc:mysql://localhost:3306/user_db";
String dbUser="root";
String dbPass="2409";  // лучше в env, но мы решили не усложнять

Connection conn=null;
try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn=DriverManager.getConnection(dbUrl, dbUser, dbPass);
    Statement st=conn.createStatement();
    ResultSet rs=st.executeQuery("select id, city_name from city order by city_name");
    StringBuilder sb=new StringBuilder();
    sb.append("[");
    boolean first=true;
    while(rs.next()){
        if(!first) sb.append(",");
        first=false;
        int id=rs.getInt("id");
        String name=rs.getString("city_name");
        if(name==null) name="";
        name=name.replace("\"","\\\"");
        sb.append("{\"id\":").append(id).append(",\"city_name\":\"").append(name).append("\"}");
    }
    sb.append("]");
    rs.close(); st.close();
    out.print(sb.toString());
} catch(Exception e){
    out.print("[{\"id\":0,\"city_name\":\"error: "+e.getMessage().replace("\"","\\\"")+"\"}]");
} finally{ if(conn!=null) try{conn.close();}catch(Exception e){} }
%>
