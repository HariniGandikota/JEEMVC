<%@ page import="com.Model.DAO, com.Model.Data" %>
<center>
    <%
        String uidStr = (String)session.getAttribute("uid");
        if (uidStr == null) { response.sendRedirect("SignIn.jsp"); } 
        else {
            Data user = DAO.getUserDetails(Integer.parseInt(uidStr));
            if (user != null) {
    %>
        <h3>Login Success, Welcome></h3>
        <table border="1" cellpadding="10">
            <tr><td><b>User ID:</b></td><td><%= user.getUserId() %></td></tr>
            <tr><td><b>Full Name:</b></td><td><%= user.getFullName() %></td></tr>
            <tr><td><b>Email:</b></td><td><%= user.getEmail() %></td></tr>
            <tr><td><b>Phone:</b></td><td><%= user.getPhoneno() %></td></tr>
            <tr><td><b>Edit:</b></td><td><a href="EditAction.jsp?uid=<%=user.getUserId()%>">Edit Details</a></td></tr>
            <tr><td><b>Delete:</b></td><td><a href="DeleteAction.jsp?uid=<%=user.getUserId()%>">Delete Account</a></td></tr>
            
        </table>
        <br>
        <br>
        <form action="EndAction.jsp" method="post" style="display:inline;">
              <button type="submit">Logout</button>
       </form>
        
    <% } } %>
</center>
