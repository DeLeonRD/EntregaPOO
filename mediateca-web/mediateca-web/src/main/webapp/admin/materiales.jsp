<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.mediateca.service.MaterialService"%>
<%@page import="com.mediateca.beans.MaterialBean"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
    com.mediateca.beans.UsuarioBean usuario = (com.mediateca.beans.UsuarioBean) session.getAttribute("usuario");
    if (usuario == null || !"ADMIN".equals(usuario.getTipo())) {
        response.sendRedirect("../login.jsp");
        return;
    }
    List<MaterialBean> materiales = MaterialService.listarTodos();
    request.setAttribute("materiales", materiales);
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Gestión de Materiales</title>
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
                <h1>Gestión de Materiales</h1>
                <span>Bienvenido, ${sessionScope.usuario.nombre}</span>
            </div>
            
            <div class="container">
                <div class="formulario">
                    <h3>Registrar Nuevo Material</h3>
                    <form action="../MaterialServlet" method="post">
                        <input type="hidden" name="accion" value="insertar">
                        <label>Título:</label>
                        <input type="text" name="titulo" required>
                        
                        <label>Tipo:</label>
                        <select name="tipo">
                            <option value="LIBRO">Libro</option>
                            <option value="DVD">DVD</option>
                            <option value="REVISTA">Revista</option>
                            <option value="CD">CD</option>
                        </select>
                        
                        <label>Autor:</label>
                        <input type="text" name="autor">
                        
                        <label>Año de Publicación:</label>
                        <input type="number" name="anioPublicacion">
                        
                        <label>Ubicación:</label>
                        <input type="text" name="ubicacion">
                        
                        <label>Cantidad Total:</label>
                        <input type="number" name="cantidadTotal" value="1">
                        
                        <input type="submit" value="Registrar Material">
                    </form>
                </div>
                
                <div class="tabla">
                    <h3>Listado de Materiales</h3>
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Título</th>
                                <th>Tipo</th>
                                <th>Autor</th>
                                <th>Año</th>
                                <th>Total</th>
                                <th>Disponible</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="m" items="${materiales}">
                                <tr>
                                    <td>${m.id}</td>
                                    <td>${m.titulo}</td>
                                    <td>${m.tipo}</td>
                                    <td>${m.autor}</td>
                                    <td>${m.anioPublicacion}</td>
                                    <td>${m.cantidadTotal}</td>
                                    <td>${m.cantidadDisponible}</td>
                                    <td>
                                        <a href="../MaterialServlet?accion=editar&id=${m.id}">Editar</a>
                                        <a href="../MaterialServlet?accion=eliminar&id=${m.id}" onclick="return confirm('¿Eliminar este material?')">Eliminar</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </body>
</html>