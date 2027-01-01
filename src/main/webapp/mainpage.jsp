<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%!
    String usessionname;
    
    %>
<%
    usessionname=session.getAttribute("usersession").toString();
    if(usessionname.isEmpty()|| usessionname.isBlank()||usessionname.equals(""))
    {
out.println("<script>alert('Session is Not Maintained');location.href='index.jsp';</script>");        
    }
    %>
<html>
    <head>
        <title>Start Page</title>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" type="text/css" href="css/style.css">
        <script src='js/script.js'></script>
    </head>
    <body>
        <form name="register" action="addteacher.jsp" method="post">
            <div id="container"><!-- comment -->
                <div id="header">
                </div>
                <div id="menus">
                    <a href="viewteacher.jsp">View Teacher</a>
                    
                    Welcome : <%=usessionname%>
                     <a href="stumainpage.jsp">Add Student</a>
                     
                     <a href="logout.jsp">Logout</a>
                </div>
                <div id="content">
                    <br><br>
                    <table id="registertable">
                        <tr>
                            <th>Register With Teacher</th>
                        </tr>
                        <tr>
                            <td>
        <input type="text" name="tid" placeholder="Enter Teacher Id" required>
                                
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <input type="text" name="tname" placeholder="Enter Teacher Name" required>
                                
                            </td>
                        </tr>
                          <tr>
                            <td>
                                <select   name="tsubject" id="tsubject" required>
                                    <option value="0">---select Subject----
                                    <option value="Java">Java
                                        <option value="Python">Python
                                        
                                </select>
                            </td>
                        </tr>
                          <tr>
                            <td>
                                <input type="text" name="tsalary" id="tsalary" placeholder="Enter Salary" required>
                                
                            </td>
                        </tr>
                          
                        <tr>
                            <td>
                                <input type="submit" value="Add">                            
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
