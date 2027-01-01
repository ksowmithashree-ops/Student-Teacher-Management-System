<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%!
    String uname,upwd;
    Connection con;
    Statement stmt;
    ResultSet rs;
    
    String query;
%>
<%
    uname=request.getParameter("uname");
    upwd=request.getParameter("upwd");
    try
    {
Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection("jdbc:mysql://localhost:3306/db_livestream?useSSL=false","root","root");
if(con!=null)
{
    stmt=con.createStatement();
query="select * from tbl_admin where username='"+uname+"' and upwd='"+upwd+"'";
out.println(query);
rs=stmt.executeQuery(query);
out.println(rs);
if(rs.next())
{
 session.setAttribute("usersession", uname);
 out.println("<script>alert('Login is Success');location.href='mainpage.jsp';</script>");   
}
else
{
out.println("<script>alert('Login is Failed');location.href='index.jsp';</script>");    
}
}
else
{
out.println("<script>alert('Not Connected to MySQL Server');location.href='index.jsp';</script>");    
}
    }
    catch(Exception e)
    {
        out.println(e.getMessage());
 //out.println("<script>alert('Not Connected to MySQL Server');location.href='index.jsp';</script>");    
       
    }
    /*if(uname.equals("LST") && upwd.equals("LST"))
    {
    //out.println("Login  in Success");  
    out.println("<script>alert('Login is Success');location.href='mainpage.jsp';</script>");
    }
    else
    {
    //    out.println("Login is Failed");
        out.println("<script>alert('Login is Failed');location.href='index.html';</script>");
    }*/
    
    %>