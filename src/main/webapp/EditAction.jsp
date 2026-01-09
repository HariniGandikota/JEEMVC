<%@ page import="com.Model.DAO, com.Model.Data, java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Editing Details</title>
    <style>
        table { border-spacing: 15px; margin-top: 50px; }
        th { text-align: left; }
    </style>
</head>
<body>
<center>
    <h2>Modify Your Profile</h2>
    <%
        // 1. Get the User ID from the URL parameter
        String uidStr = request.getParameter("uid");
        if (uidStr != null) {
            Integer userid = Integer.parseInt(uidStr.trim().replace(">", ""));
            Data d = new Data();
            d.setUserId(userid);
            List<Data> li =DAO.fetch(d); 
            ListIterator<Data> lit = li.listIterator();
            
            if (lit.hasNext()) {
                Data d2 = lit.next();
    %>
                <form action="Edit.js" method="post">
                    <table>
                    <tr>
                    <th>User Id:</th>
                    <td> <input type="text" name="uid" value="<%= d2.getUserId() %>"></td>
                    </tr>
                        <tr>
                            <th>Full Name:</th>
                            <td><input type="text" name="fn" value="<%= d2.getFullName() %>"></td>
                        </tr>
                        <tr>
                            <th>Email:</th>
                            <td><input type="email" name="em" value="<%= d2.getEmail() %>"></td>
                        </tr>
                        <tr>
                            <th>Phone No:</th>
                            <td><input type="text" name="ph" value="<%= d2.getPhoneno() %>"></td>
                        </tr>
                        <tr>
                            <th>Gender:</th>
                            <td>
                                <input type="radio" name="gn" value="Male" <%= "Male".equals(d2.getGender()) ? "checked" : "" %>> Male
                                <input type="radio" name="gn" value="Female" <%= "Female".equals(d2.getGender()) ? "checked" : "" %>> Female
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2" style="text-align: center;">
                                <input type="submit" value="Edit">
                            </td>
                        </tr>
                    </table>
                </form>
    <%
            } else {
                out.println("<h3 style='color:red;'>User not found in records.</h3>");
            }
        }
    %>
    <br>
    <a href="Welcome.jsp">Back to Profile</a>
</center>
</body>
</html>
