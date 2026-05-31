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
    String tipo = usuario.getTipo();
    if (!"PROFESOR".equals(tipo) && !"EMPLEADO".equals(tipo)) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    List<Object[]> prestamosActivos = PrestamoService.buscarPrestamosActivos();
    request.setAttribute("prestamosActivos", prestamosActivos);
    
    String error = request.getParameter("error");
    String success = request.getParameter("success");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Registrar Devolución</title>
        <link rel="stylesheet" href="../css/styles.css">
    </head>
    <body>
        <div class="menu-lateral">
            <h2>Mediateca Don Bosco</h2>
            <h3>Docente / Empleado</h3>
            <a href="dashboard.jsp">Inicio</a>
            <a href="prestamo.jsp">Registrar Préstamo</a>
            <a href="devolucion.jsp">Registrar Devolución</a>
            <a href="buscarPrestamos.jsp">Consultar Préstamos</a>
            <a href="../LogoutServlet">Cerrar Sesión</a>
        </div>
        
        <div class="contenido-principal">
            <div class="header">
                <h1>Registrar Devolución</h1>
                <span>Bienvenido, ${sessionScope.usuario.nombre}</span>
            </div>
            
            <div class="container">
                <% if ("error".equals(error)) { %>
                    <div class="error">Error al registrar la devolución</div>
                <% } else if ("success".equals(success)) { %>
                    <div class="success">Devolución registrada exitosamente</div>
                <% } %>
                
                <div class="tabla">
                    <h3>Préstamos Activos</h3>
                    <table border="1">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Usuario</th>
                                <th>Material</th>
                                <th>Fecha Préstamo</th>
                                <th>Fecha Esperada</th>
                                <th>Días Retraso</th>
                                <th>Mora</th>
                                <th>Acción</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="p" items="${prestamosActivos}">
                                <c:set var="diasRetraso" value="${p[6]}" />
                                <c:set var="mora" value="${p[7]}" />
                                <tr>
                                    <td>${p[0]}</td>
                                    <td>${p[1]}</td>
                                    <td>${p[2]}</td>
                                    <td>${p[3]}</td>
                                    <td>${p[4]}</td>
                                    <td class="<c:if test='${diasRetraso > 0}'>error</c:if>">${diasRetraso}</td>
                                    <td class="<c:if test='${mora > 0}'>error</c:if>">$${mora}</td>
                                    <td>
                                        <form action="../DevolucionServlet" method="post" onsubmit="return confirm('¿Confirmar devolución? Mora a pagar: $${mora}')">
                                            <input type="hidden" name="idPrestamo" value="${p[0]}">
                                            <input type="hidden" name="idMaterial" value="${p[5]}">
                                            <input type="submit" value="Registrar Devolución">
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty prestamosActivos}">
                                <tr>
                                    <td colspan="8">No hay préstamos activos</td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </body>
</html>