<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%!
    int stuid;
    Connection con;
    Statement stmt;
    ResultSet rs;
    
    String query;
    String stuname,stucourse;
%>
<%
try
    {
Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection("jdbc:mysql://localhost:3306/db_livestream?useSSL=false","root","root");
if(con!=null)
{
stmt=con.createStatement();
stuid=Integer.parseInt(request.getParameter("q"));
query="select * from tbl_tstudent where stuid='"+stuid+"'";
rs=stmt.executeQuery(query);
if(rs.next())
{
stuname=rs.getString("stuname");
stucourse=rs.getString("stucourse");

}
//out.println(tname+","+tsubject+","+tsalary);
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
        <form name="register" action="updatestudent.jsp" method="post">
            <div id="container"><!-- comment -->
                <div id="header">
                </div>
                <div id="menus">
                    <a href="viewstudent.jsp">View Student</a>
                </div>
                <div id="content">
                    <br><br>
                    <table id="registertable">
                        <tr>
                            <th>Edit Student</th>
                        </tr>
                        <tr>
                            <td>
                                <input type="text" name="stuid" placeholder="Enter Student Id" required value="<%=stuid%>" readonly>
                                
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <input type="text" name="stuname" placeholder="Enter Student Name" required value="<%=stuname%>">
                                
                            </td>
                        </tr>
                          <tr>
                            <td>
                                <select   name="stucourse" id="stucourse" required>
                                    <option value="<%=stucourse%>"><%=stucourse%>
                                    <option value="0">---select Courses----
                                    <option value="Java">Java
                                        <option value="Python">Python
                                        
                                </select>
                            </td>
                        </tr>
                       
                          
                        <tr>
                            <td>
                                <input type="submit" value="Update">                            
                            </td>
                        </tr>
                       
                    </table>   
                    <!-- comment -->
                </div>
                <div id="footer">
                </div>
            </div>
        </form>
    </body>
</html>
