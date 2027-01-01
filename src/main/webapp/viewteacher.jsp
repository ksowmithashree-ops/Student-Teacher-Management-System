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
query="select * from tbl_teacher";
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
        <link
      href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet"
    />
    <link
      rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css"
    />
    <!-- DataTables CSS -->
    <link
      href="https://cdn.datatables.net/2.1.8/css/dataTables.dataTables.min.css"
      rel="stylesheet"
    />

    <!-- Buttons CSS -->
    <link
      href="https://cdn.datatables.net/buttons/3.2.0/css/buttons.dataTables.min.css"
      rel="stylesheet"
    />
    </head>
    <body>
        <form name="register" action="addteacher.jsp" method="post">
            <div id="container"><!-- comment -->
                <div id="header">
                </div>
                <div id="menus">
                    <a href="viewteacher.jsp">View Teacher</a>
                </div>
                <div id="content">
                    <br><br>
                    <table id="registertable"       class="table table-striped table-bordered table-sm" border="1">
                        <thead>
                        <tr><th colspan="6">Teacher Information</th></tr>
                        <tr>
                            <th>TID</th>
                            <th>TName</th>
                            <th>TSubject</th>
                            <th>Tsalary</th>
                            <th>Edit</th><!-- comment -->
                            <th>Delete</th>
                        </tr>
                        </thead>
                        <tbody>
                    <%
                        while(rs.next())
                    {
                        String tid=rs.getString("tid");
                        %>
             <tr><td><%=tid%></td>
                 <td><%=rs.getString("tname")%></td>
                  <td><%=rs.getString("tsubject")%></td>
                   <td><%=rs.getString("tsalary")%></td>
                   
  <td><a href='editteacher.jsp?q=<%=tid%>'>
  <i class="fa-solid fa-pen-to-square"></i></td>
  <td><a href='deleteteacher.jsp?q=<%=tid%>'>
  <i class="fa-mosaic fa-solid fa-trash"></i>
  <img src="images/pencil.png"  style='width:25px;height:25px;'>
  
  </td>
  
             </tr>
    
                     <%}
                        %>
  </tbody>
                    </table>   
                    <!-- comment -->
                </div>
                <div id="footer">
                </div>
            </div>
        </form>
  
  <!-- jQuery -->
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>

    <!-- DataTables -->
    <script src="https://cdn.datatables.net/2.1.8/js/dataTables.min.js"></script>

    <!-- Buttons Extension -->
    <script src="https://cdn.datatables.net/buttons/3.2.0/js/dataTables.buttons.min.js"></script>

    <!-- Export Dependencies -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jszip/3.10.1/jszip.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.2.7/pdfmake.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.2.7/vfs_fonts.js"></script>

    <!-- HTML5 Export Buttons -->
    <script src="https://cdn.datatables.net/buttons/3.2.0/js/buttons.html5.min.js"></script>

    <!-- Print Button -->
    <script src="https://cdn.datatables.net/buttons/3.2.0/js/buttons.print.min.js"></script>
    <script>
      $(document).ready(function () {
        new DataTable("#registertable", {
          pageLength: 10,
          lengthMenu: [5, 10, 25, 50, 100],
          ordering: true,
          searching: true,
          paging: true,
          info: true,
          layout: {
            topStart: { buttons: ["copy", "csv", "excel", "pdf", "print"] },
            topEnd: "search",
            bottomStart: ["pageLength", "info"],
            bottomEnd: "paging"
          };
        });
      });
    </script>
    </body>
</html>







