
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%!
    Connection con;
    Statement stmt;
    ResultSet rs;
    int tid;
    String tname,tsubject,tsalary;
    String query;
    int res;
    %>
<%
  tid=Integer.parseInt(request.getParameter("tid"));
  tname=request.getParameter("tname");
  tsubject=request.getParameter("tsubject");
  tsalary=request.getParameter("tsalary");
    try
    {
Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection("jdbc:mysql://localhost:3306/db_livestream?useSSL=false","root","root");
if(con!=null)
{
    stmt=con.createStatement();
query="update tbl_teacher set tname='"+tname+"',tsubject='"+tsubject+"',tsalary='"+tsalary+"' where tid='"+tid+"'";
out.println(query);
res=stmt.executeUpdate(query);
if(res>0)
{
 out.println("<script>alert('Updated Successfully');location.href='viewteacher.jsp';</script>");    
    
}
else
{
out.println("<script>alert('Error in Insertion');location.href='mainpage.jsp';</script>");    
     

}
}
    }
    catch(Exception e)
    {
        out.println(e.getMessage());
 //out.println("<script>alert('Not Connected to MySQL Server');location.href='index.jsp';</script>");    
       
    }
%>