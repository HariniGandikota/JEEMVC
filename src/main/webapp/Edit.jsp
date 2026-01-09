<%@ page import="com.Model.DAO, com.Model.Data" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Processing</title>
</head>
<body>
<% 
    try {
        String uid = request.getParameter("uid");
        String password = request.getParameter("pa");
        String fullname = request.getParameter("fn");
        String email = request.getParameter("em");
        String phno = request.getParameter("phno");
        String gender = request.getParameter("gn");

        // 2. Data type conversion with safety cleaning
        Integer userid = Integer.parseInt(uid.trim().replace(">", ""));
        Long phoneno = Long.parseLong(phno.trim());
        
        // 3. Populate Data object
        Data d = new Data();
        d.setUserId(userid);
        d.setPassword(password);
        d.setFullName(fullname);
        d.setEmail(email);
        d.setPhoneno(phoneno);
        d.setGender(gender);
        
        // 4. Call DAO (Note: method name must match your DAO.java exactly)
        int res = DAO.update(d); 
        
        if(res > 0) {
            response.sendRedirect("SignIn.jsp?msg=update");
        } else {
            response.sendRedirect("SignIn.jsp?msg=noupdate");
        }

    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("SignIn.jsp?msg=error");
    }

    // 5. Handling messages for display (If this logic is for the SAME page)
    String msg = request.getParameter("msg");
    if("error".equals(msg)) { out.print("System Error Occurred."); }
    if("invalid".equals(msg)) { out.print("Invalid Credentials."); }
    if("end".equals(msg)) { out.print("Session Ended."); }
    if("update".equals(msg)) { out.print("Profile Updated Successfully."); }
    if("noupdate".equals(msg)) { out.print("Update Failed."); }
%>
</body>
</html>
