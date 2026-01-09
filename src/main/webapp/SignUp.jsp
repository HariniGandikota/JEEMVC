<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head><title>Sign Up</title></head>
<body>
<center>
    <h1>Create Account</h1>
    <form action="SignupAction.jsp" method="post">
        <input type="text" name="uid" placeholder="User ID (Numbers only)" required><br><br>
        <input type="password" name="pa" placeholder="Password" required><br><br>
        <input type="text" name="fn" placeholder="Full Name" required><br><br>
        <input type="email" name="em" placeholder="Email" required><br><br>
        <input type="text" name="phno" placeholder="Phone Number" required><br><br>
        Gender: 
        <input type="radio" name="gn" value="Male" checked> Male
        <input type="radio" name="gn" value="Female"> Female<br><br>
        <input type="submit" value="Sign Up">
    </form>
    <%
        String msg = request.getParameter("msg");
        if("valid".equals(msg)) out.print("<h3 style='color:green;'>Account Created Successfully!</h3>");
        if("invalid".equals(msg)) out.print("<h3 style='color:red;'>Error: Could not create account. Check Console.</h3>");
    %>
</center>
</body>
</html>
