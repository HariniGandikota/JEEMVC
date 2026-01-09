<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sign In Page</title>
    <style>
        body { font-family: Arial, sans-serif; margin-top: 50px; }
        table { border-spacing: 10px; }
        .error { color: red; font-size: 18px; }
    </style>
</head>
<body>
<center>
    <h1>Welcome to Sign In Page</h1>
    
    <form action="SignInAction.jsp" method="post">
        <table>
            <tr>
                <td><input type="text" name="uid" placeholder="Enter User Id" required></td>
            </tr>
            <tr>
                <td><input type="password" name="pa" placeholder="Enter Password" required></td>
            </tr>
            <tr>
                <td style="text-align: center;">
                    <input type="submit" value="Sign In">
                </td>
            </tr>
        </table>
    </form>

        <%
        String msg = request.getParameter("msg");
        
        // 1. Handling Errors and Invalid Logins
        if("error".equals(msg)){
    %>
        <h2 class="error">System Error: Please check inputs</h2>
    <%
        } else if("invalid".equals(msg)){
    %>
        <h2 class="error">Invalid UserID or Password</h2>
    <%
        }
        
        // 2. Handling Profile Updates
        else if("update".equals(msg)){
    %>
        <h2 style="color: green;">Profile Updated Successfully!</h2>
    <%
        } else if("noupdate".equals(msg)){
    %>
        <h2 class="error">Update Failed: No changes made</h2>
    <%
        }

        // 3. Handling Account Deletions
        else if("delete".equals(msg)){
    %>
        <h2 style="color: orange;">Account Deleted Successfully</h2>
    <%
        } else if("nodelete".equals(msg)){
    %>
        <h2 class="error">Delete Failed: Account not found</h2>
    <%
        }

        // 4. Handling Logout
        else if("end".equals(msg)){
    %>
        <h2 style="color: blue;">Successfully Logged Out</h2>
    <%
        } 
    %>
    
</center>
</body>
</html>
