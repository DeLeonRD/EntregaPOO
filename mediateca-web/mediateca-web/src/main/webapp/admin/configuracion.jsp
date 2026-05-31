<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mediateca.service.ConfiguracionService"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
    com.mediateca.beans.UsuarioBean usuario = (com.mediateca.beans.UsuarioBean) session.getAttribute("usuario");
    if (usuario == null || !"ADMIN".equals(usuario.getTipo())) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    double moraPorDia = ConfiguracionService.getMoraPorDia();
    int maxPrestamos = ConfiguracionService.getMaxEjemplaresPrestamo();
    
    String error = request.getParameter("error");
    String success = request.getParameter("success");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Configuración del Sistema</title>
        <link rel="stylesheet" href="../css/styles.css">
    </head>
    <body>
        <div class="menu-lateral">
            <h2>Mediateca Don Bosco</h2>
            <h3>Administrador</h3>
            <a href="dashboard.jsp">Inicio</a>
            <a href="usuarios.jsp">Gestión de Usuarios</a>
            <a href="materiales.jsp">Gestión de Materiales</a>
            <a href="configuracion.jsp">Configuración</a>
            <a href="../LogoutServlet">Cerrar Sesión</a>
        </div>
        
        <div class="contenido-principal">
            <div class="header">
                <h1>Configuración del Sistema</h1>
                <span>Bienvenido, ${sessionScope.usuario.nombre}</span>
            </div>
            
            <div class="container">
                <% if ("success".equals(success)) { %>
                    <div class="success">Configuración actualizada exitosamente</div>
                <% } else if ("error".equals(error)) { %>
                    <div class="error">Error al actualizar la configuración</div>
                <% } %>
                
                <div class="formulario">
                    <h3>Parámetros del Sistema</h3>
                    <form action="../ConfiguracionServlet" method="post">
                        <label>Mora por día (USD):</label>
                        <input type="number" step="0.01" name="moraPorDia" value="<%= moraPorDia %>" required>
                        
                        <label>Máximo ejemplares por préstamo:</label>
                        <input type="number" name="maxPrestamos" value="<%= maxPrestamos %>" required>
                        
                        <input type="submit" value="Guardar Configuración">
                    </form>
                </div>
            </div>
        </div>
    </body>
</html>