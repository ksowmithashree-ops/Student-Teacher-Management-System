
<html>
    <head>
        <title>Start Page</title>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" type="text/css" href="css/style.css">
        <script src='js/script.js'></script>
    </head>
    <body>
        <form name="register" action="loginvalidation.jsp" method="post">
            <div id="container"><!-- comment -->
                <div id="header">
                </div>
                <div id="menus">
                </div>
                <div id="content">
                    <br><br>
                    <table id="registertable">
                        <tr>
                            <th>Register With Your Account</th>
                        </tr>
                        <tr>
                            <td>
        <input type="text" name="uname" placeholder="Enter UserName" onKeyPress='return onlyAlphabet(event)' required>
                                
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <input type="password" name="upwd" placeholder="Enter Password" required>
                                
                            </td>
                        </tr>
                          <tr>
                            <td>
                                <input type="password" name="ucpwd" onBlur='return checkPassword();' placeholder="Enter Confirm Password" required>
                                
                            </td>
                        </tr>
                          <tr>
                            <td>
                                <input type="email" name="uemail" placeholder="Enter EmailId" required>
                                
                            </td>
                        </tr>
                          <tr>
                            <td>
                                <input type="text" name="umobile" id="umobile" onkeypress='return onlyNumber(event);' placeholder="Enter Mobile Number" maxlength=10 required>
                                
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <input type="submit" value="SignIn">                            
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
