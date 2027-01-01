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
        <form name="register" action="addstudent.jsp" method="post">
            <div id="container"><!-- comment -->
                <div id="header">
                </div>
                <div id="menus">
                    <a href="viewstudent.jsp">View Student</a>
                    
                    Welcome : <%=usessionname%>
                     
                 
                    <a href="logout.jsp">Logout</a>
                </div>
                <div id="content">
                    <br><br>
                    <table id="registertable">
                        <tr>
                            <th>Register With Student</th>
                        </tr>
                        <tr>
                            <td>
        <input type="text" name="stuid" placeholder="Enter Student Id" required>
                                
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <input type="text" name="stuname" placeholder="Enter Student Name" required>
                                
                            </td>
                        </tr>
                          <tr>
                            <td>
                                <select   name="stucourse" id="stucourse" required>
                                    <option value="0">---select Course----
                                    <option value="Java">Java
                                        <option value="Python">Python
                                        
                                </select>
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
