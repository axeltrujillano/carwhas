<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // Esta página no muestra nada: solo redirige. El visitante sin sesión va a la landing
    // publica (/inicio); con sesión, el InicioServlet lo manda al dashboard (/dashboard).
    response.sendRedirect(request.getContextPath() + "/inicio");
%>
