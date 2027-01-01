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
try
    {
Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection("jdbc:mysql://localhost:3306/db_livestream?useSSL=false","root","root");
if(con!=null)
{
    stmt=con.createStatement();
query="select * from tbl_tstudent";
rs=stmt.executeQuery(query);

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
<html>
    <head>
        <title>Start Page</title>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" type="text/css" href="css/style.css">
        <script src='js/script.js'></script>
    </head>
    <body>
        <form name="register" action="addstudent.jsp" method="post">
            <div id="container"><!-- comment -->
                <div id="header">
                </div>
                <div id="menus">
                    <a href="viewstudent.jsp">View Student</a>
                </div>
                <div id="content">
                    <br><br>
                    <table id="registertable" border="1">
                        <tr><th colspan="6">Student Information</th></tr>
                        <tr>
                            <th>stuID</th>
                            <th>stuName</th>
                            <th>stucourse</th>
                            
                            <th>Edit</th><!-- comment -->
                            <th>Delete</th>
                        </tr>
                    <%
                        while(rs.next())
                    {
                        String stuid=rs.getString("stuid");
                        %>
             <tr><td><%=stuid%></td>
                 <td><%=rs.getString("stuname")%></td>
                  <td><%=rs.getString("stucourse")%></td>
                   
                   
  <td><a href='editstudent.jsp?q=<%=stuid%>'>
  Edit</td>
  <td><a href='deletestudent.jsp?q=<%=stuid%>'>
  Delete</td>
  
             </tr>
    
                     <%}
                        %>
                    </table>   
                    <!-- comment -->
                </div>
                <div id="footer">
                </div>
            </div>
        </form>
    </body>
</html>







