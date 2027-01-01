




<html>
    <head>
        <title>Start Page</title>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" type="text/css" href="css/style.css">
    </head>
    <body>
        <form name="login" action="loginvalidation.jsp" method="post">
            <div id="container"><!-- comment -->
                <div id="header">
                </div>
                <div id="menus">
                </div>
                <div id="content">
                    <br><br>
                    <table id="contenttable">
                        <tr>
                            <th>Sign In With Your Account</th>
                        </tr>
                        <tr>
                            <td>
        <input type="text" name="uname" placeholder="Enter UserName" required>
                                
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <input type="password" name="upwd" placeholder="Enter Password" required>
                                
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <input type="submit" value="SignIn">                            
                            </td>
                        </tr>
                        <tr>
                            <td>
                                If New user <a href="register.jsp"> 
                                    Click Here
                                </a>
                            </td>    
                        </tr>
                        <tr>
                            <td>
                                <a href="forgotpassword.jsp">
                                    Forgot Password
                                </a>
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
