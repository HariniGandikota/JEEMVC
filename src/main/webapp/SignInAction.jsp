<%@page import="com.Model.DAO, com.Model.Data"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    try {
        String uidStr = request.getParameter("uid");
        String pass = request.getParameter("pa");

        if (uidStr != null && !uidStr.trim().isEmpty() && pass != null) {
            Data d = new Data();
            d.setUserId(Integer.parseInt(uidStr));
            d.setPassword(pass);

            if (DAO.validate(d)) {
                // SUCCESS: Store attributes for Welcome.jsp
                session.setAttribute("uid", uidStr);
                session.setAttribute("password", pass);
                response.sendRedirect("Welcome.jsp"); 
            } else {
                response.sendRedirect("SignIn.jsp?msg=invalid"); 
            }
        } else {
            response.sendRedirect("SignIn.jsp?msg=error");
        }
    } catch (Exception e) {
        e.printStackTrace(); // Log error to Tomcat console
        response.sendRedirect("SignIn.jsp?msg=error");
    }
%>
