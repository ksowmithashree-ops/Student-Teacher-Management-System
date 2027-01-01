<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%!
    int tid;
    Connection con;
    Statement stmt;
    ResultSet rs;
    
    String query;
    String tname,tsubject,tsalary;
%>
<%
try
    {
Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection("jdbc:mysql://localhost:3306/db_livestream?useSSL=false","root","root");
if(con!=null)
{
stmt=con.createStatement();
tid=Integer.parseInt(request.getParameter("q"));
query="select * from tbl_teacher where tid='"+tid+"'";
rs=stmt.executeQuery(query);
if(rs.next())
{
tname=rs.getString("tname");
tsubject=rs.getString("tsubject");
tsalary=rs.getString("tsalary");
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
        <form name="register" action="updateteacher.jsp" method="post">
            <div id="container"><!-- comment -->
                <div id="header">
                </div>
                <div id="menus">
                    <a href="viewteacher.jsp">View Teacher</a>
                </div>
                <div id="content">
                    <br><br>
                    <table id="registertable">
                        <tr>
                            <th>Edit Teacher</th>
                        </tr>
                        <tr>
                            <td>
                                <input type="text" name="tid" placeholder="Enter Teacher Id" required value="<%=tid%>" readonly>
                                
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <input type="text" name="tname" placeholder="Enter Teacher Name" required value="<%=tname%>">
                                
                            </td>
                        </tr>
                          <tr>
                            <td>
                                <select   name="tsubject" id="tsubject" required>
                                    <option value="<%=tsubject%>"><%=tsubject%>
                                    <option value="0">---select Subject----
                                    <option value="Java">Java
                                        <option value="Python">Python
                                        
                                </select>
                            </td>
                        </tr>
                          <tr>
                            <td>
                                <input type="text" name="tsalary" value="<%=tsalary%>" id="tsalary" placeholder="Enter Salary" required>
                                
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
