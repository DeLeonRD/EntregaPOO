<%@page contentType="text/html" pageEncoding="UTF-8"%>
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
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Panel Docente - Mediateca</title>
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
                <h1>Panel Docente / Empleado</h1>
                <span>Bienvenido, ${sessionScope.usuario.nombre}</span>
            </div>
            
            <div class="container">
                <h2>Sistema de Gestión de Préstamos</h2>
                <p>Desde este panel puede registrar préstamos, devoluciones y consultar el historial de préstamos.</p>
            </div>
        </div>
    </body>
</html>