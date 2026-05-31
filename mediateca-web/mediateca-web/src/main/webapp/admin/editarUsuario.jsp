<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mediateca.beans.UsuarioBean"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
    com.mediateca.beans.UsuarioBean usuario = (com.mediateca.beans.UsuarioBean) session.getAttribute("usuario");
    if (usuario == null || !"ADMIN".equals(usuario.getTipo())) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    UsuarioBean u = (UsuarioBean) request.getAttribute("usuario");
    if (u == null) {
        response.sendRedirect("usuarios.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Editar Usuario</title>
        <link rel="stylesheet" href="../css/styles.css">
    </head>
    <body>
        <div class="menu-lateral">
            <h2>Mediateca Don Bosco</h2>
            <h3>Administrador</h3>
            <a href="dashboard.jsp">Inicio</a>
            <a href="usuarios.jsp">Gestion de Usuarios</a>
            <a href="materiales.jsp">Gestion de Materiales</a>
            <a href="configuracion.jsp">Configuracion</a>
            <a href="../LogoutServlet">Cerrar Sesion</a>
        </div>
        
        <div class="contenido-principal">
            <div class="header">
                <h1>Editar Usuario</h1>
                <span>Bienvenido, ${sessionScope.usuario.nombre}</span>
            </div>
            
            <div class="container">
                <div class="formulario">
                    <form action="UsuarioServlet" method="post">
                        <input type="hidden" name="accion" value="actualizar">
                        <input type="hidden" name="id" value="<%= u.getIdUsuario() %>">
                        
                        <label>Nombre:</label>
                        <input type="text" name="nombre" value="<%= u.getNombre() %>" required>
                        
                        <label>Email:</label>
                        <input type="email" name="email" value="<%= u.getEmail() %>" required>
                        
                        <label>Tipo:</label>
                        <select name="tipo">
                            <option value="ALUMNO" <%= "ALUMNO".equals(u.getTipo()) ? "selected" : "" %>>Alumno</option>
                            <option value="PROFESOR" <%= "PROFESOR".equals(u.getTipo()) ? "selected" : "" %>>Profesor</option>
                            <option value="EMPLEADO" <%= "EMPLEADO".equals(u.getTipo()) ? "selected" : "" %>>Empleado</option>
                            <option value="ADMIN" <%= "ADMIN".equals(u.getTipo()) ? "selected" : "" %>>Administrador</option>
                        </select>
                        
                        <label>Carrera:</label>
                        <input type="text" name="carrera" value="<%= u.getCarrera() != null ? u.getCarrera() : "" %>">
                        
                        <label>Telefono:</label>
                        <input type="text" name="telefono" value="<%= u.getTelefono() != null ? u.getTelefono() : "" %>">
                        
                        <input type="submit" value="Guardar Cambios">
                        <a href="usuarios.jsp" class="btn">Cancelar</a>
                    </form>
                </div>
            </div>
        </div>
    </body>
</html>