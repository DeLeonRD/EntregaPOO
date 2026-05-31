<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mediateca.service.MaterialService"%>
<%@page import="com.mediateca.beans.MaterialBean"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
    String idParam = request.getParameter("id");
    if (idParam == null || idParam.isEmpty()) {
        response.sendRedirect("catalogo.jsp");
        return;
    }
    
    int id = Integer.parseInt(idParam);
    MaterialBean material = MaterialService.obtenerPorId(id);
    if (material == null) {
        response.sendRedirect("catalogo.jsp");
        return;
    }
    request.setAttribute("m", material);
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Detalle del Material</title>
        <link rel="stylesheet" href="css/styles.css">
    </head>
    <body>
        <div class="header">
            <h1>Detalle del Material</h1>
            <a href="catalogo.jsp">Volver al Catálogo</a>
            <a href="login.jsp">Iniciar Sesión</a>
        </div>
        
        <div class="container">
            <div class="formulario">
                <h3>${m.titulo}</h3>
                <p><strong>Tipo:</strong> ${m.tipo}</p>
                <p><strong>Autor:</strong> ${m.autor}</p>
                <p><strong>Año de Publicación:</strong> ${m.anioPublicacion}</p>
                <p><strong>Ubicación:</strong> ${m.ubicacion}</p>
                <p><strong>Cantidad Total:</strong> ${m.cantidadTotal}</p>
                <p><strong>Cantidad Disponible:</strong> ${m.cantidadDisponible}</p>
                <p><strong>Disponibilidad:</strong> 
                    <c:choose>
                        <c:when test="${m.cantidadDisponible > 0}">
                            <span class="disponible">Disponible</span>
                        </c:when>
                        <c:otherwise>
                            <span class="no-disponible">No disponible</span>
                        </c:otherwise>
                    </c:choose>
                </p>
                <a href="catalogo.jsp" class="btn">Volver al Catálogo</a>
            </div>
        </div>
    </body>
</html>