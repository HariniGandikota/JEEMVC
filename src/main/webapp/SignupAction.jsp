<%@page import="com.Model.DAO, com.Model.Data"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    try {
        String uidStr = request.getParameter("uid");
        String pass = request.getParameter("pa");
        String fname = request.getParameter("fn");
        String mail = request.getParameter("em");
        String phoneStr = request.getParameter("phno");
        String gen = request.getParameter("gn");

        Data d = new Data();
        d.setUserId(Integer.parseInt(uidStr));
        d.setPassword(pass);
        d.setFullName(fname);
        d.setEmail(mail);
        d.setPhoneno(Long.parseLong(phoneStr));
        d.setGender(gen);

        int res = DAO.insert(d);
        if(res > 0) {
            response.sendRedirect("SignUp.jsp?msg=valid");
        } else {
            response.sendRedirect("SignUp.jsp?msg=invalid");
        }
    } catch (Exception e) {
        e.printStackTrace(); // View actual error in Tomcat Console
        response.sendRedirect("SignUp.jsp?msg=invalid");
    }
%>
