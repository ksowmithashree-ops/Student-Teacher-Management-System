
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%!
    Connection con;
    Statement stmt;
    ResultSet rs;
    int stuid;
    String query;
    int res;
    %>
<%
  stuid=Integer.parseInt(request.getParameter("q"));
 
    try
    {
Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection("jdbc:mysql://localhost:3306/db_livestream?useSSL=false","root","root");
if(con!=null)
{
    stmt=con.createStatement();
query="delete from tbl_tstudent where stuid='"+stuid+"'";
res=stmt.executeUpdate(query);
if(res>0)
{
 out.println("<script>alert('Deleted Successfully');location.href='viewstudent.jsp';</script>");    
    
}
else
{
out.println("<script>alert('Error in Insertion');location.href='stumainpage.jsp';</script>");    
     

}
}
    }
    catch(Exception e)
    {
        out.println(e.getMessage());
 //out.println("<script>alert('Not Connected to MySQL Server');location.href='index.jsp';</script>");    
       
    }
%>