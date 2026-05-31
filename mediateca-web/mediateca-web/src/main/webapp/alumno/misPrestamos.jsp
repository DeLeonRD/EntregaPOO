<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.mediateca.service.PrestamoService"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
    com.mediateca.beans.UsuarioBean usuario = (com.mediateca.beans.UsuarioBean) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
    if (!"ALUMNO".equals(usuario.getTipo())) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    int idUsuario = usuario.getIdUsuario();
    List<Object[]> prestamos = PrestamoService.buscarPrestamos(idUsuario, null, null);
    request.setAttribute("prestamos", prestamos);
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Mis Préstamos</title>
        <link rel="stylesheet" href="../css/styles.css">
    </head>
    <body>
        <div class="menu-lateral">
            <h2>Mediateca Don Bosco</h2>
            <h3>Alumno</h3>
            <a href="dashboard.jsp">Inicio</a>
            <a href="misPrestamos.jsp">Mis Préstamos</a>
            <a href="../LogoutServlet">Cerrar Sesión</a>
        </div>
        
        <div class="contenido-principal">
            <div class="header">
                <h1>Mis Préstamos</h1>
                <span>Bienvenido, ${sessionScope.usuario.nombre}</span>
            </div>
            
            <div class="container">
                <div class="tabla">
                    <table border="1">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Material</th>
                                <th>Tipo</th>
                                <th>Fecha Préstamo</th>
                                <th>Fecha Esperada</th>
                                <th>Estado</th>
                                <th>Mora USD</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="p" items="${prestamos}">
                                <tr>
                                    <td>${p[0]}</td>
                                    <td>${p[4]}</td>
                                    <td>${p[3]}</td>
                                    <td>${p[5]}</td>
                                    <td>${p[6]}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${p[7] == 'ACTIVO'}">
                                                <span class="activo">EN CIRCULACIÓN</span>
                                            </c:when>
                                            <c:otherwise>
                                                ${p[7]}
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>$${p[8]}</td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty prestamos}">
                                <tr>
                                    <td colspan="7">No tiene préstamos registrados</td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </body>
</html>