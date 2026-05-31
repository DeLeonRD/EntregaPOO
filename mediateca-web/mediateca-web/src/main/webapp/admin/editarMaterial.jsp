<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mediateca.beans.MaterialBean"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
    com.mediateca.beans.UsuarioBean usuario = (com.mediateca.beans.UsuarioBean) session.getAttribute("usuario");
    if (usuario == null || !"ADMIN".equals(usuario.getTipo())) {
        response.sendRedirect("../login.jsp");
        return;
    }
    MaterialBean m = (MaterialBean) request.getAttribute("material");
    if (m == null) {
        response.sendRedirect("materiales.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Editar Material</title>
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
                <h1>Editar Material</h1>
                <span>Bienvenido, ${sessionScope.usuario.nombre}</span>
            </div>
            
            <div class="container">
                <div class="formulario">
                    <form action="MaterialServlet" method="post">
                        <input type="hidden" name="accion" value="actualizar">
                        <input type="hidden" name="id" value="<%= m.getId() %>">
                        
                        <label>Titulo:</label>
                        <input type="text" name="titulo" value="<%= m.getTitulo() %>" required>
                        
                        <label>Tipo:</label>
                        <select name="tipo">
                            <option value="LIBRO" <%= "LIBRO".equals(m.getTipo()) ? "selected" : "" %>>Libro</option>
                            <option value="DVD" <%= "DVD".equals(m.getTipo()) ? "selected" : "" %>>DVD</option>
                            <option value="REVISTA" <%= "REVISTA".equals(m.getTipo()) ? "selected" : "" %>>Revista</option>
                            <option value="CD" <%= "CD".equals(m.getTipo()) ? "selected" : "" %>>CD</option>
                        </select>
                        
                        <label>Autor:</label>
                        <input type="text" name="autor" value="<%= m.getAutor() != null ? m.getAutor() : "" %>">
                        
                        <label>Año de Publicacion:</label>
                        <input type="number" name="anioPublicacion" value="<%= m.getAnioPublicacion() %>">
                        
                        <label>Ubicacion:</label>
                        <input type="text" name="ubicacion" value="<%= m.getUbicacion() != null ? m.getUbicacion() : "" %>">
                        
                        <label>Cantidad Total:</label>
                        <input type="number" name="cantidadTotal" value="<%= m.getCantidadTotal() %>">
                        
                        <label>Cantidad Disponible:</label>
                        <input type="number" name="cantidadDisponible" value="<%= m.getCantidadDisponible() %>">
                        
                        <input type="submit" value="Guardar Cambios">
                        <a href="materiales.jsp" class="btn">Cancelar</a>
                    </form>
                </div>
            </div>
        </div>
    </body>
</html>