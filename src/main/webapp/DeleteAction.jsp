<%@page import="com.Model.DAO, com.Model.Data"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    try {
        String uid = request.getParameter("uid");
        
        if (uid != null) {
            // Clean the input to remove accidental spaces or '>' characters
            Integer userId = Integer.parseInt(uid.trim().replace(">", ""));
            
            Data d = new Data();
            d.setUserId(userId);

            int res = DAO.delete(d);
            
            if (res > 0) {
                // IMPORTANT: Destroy the session after deleting the account
                session.invalidate();
                response.sendRedirect("SignIn.jsp?msg=delete");
            } else {
                response.sendRedirect("SignIn.jsp?msg=nodelete");
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("SignIn.jsp?msg=error");
    }
%>
