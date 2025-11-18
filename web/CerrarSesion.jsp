<%@page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Invalidar la sesión
    session.invalidate();
    // Redirigir al login o página principal
    response.sendRedirect("index.jsp"); // Cambia Login.jsp por tu página de inicio
%>