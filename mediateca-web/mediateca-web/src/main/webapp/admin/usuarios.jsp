<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.mediateca.service.UsuarioService"%>
<%@page import="com.mediateca.beans.UsuarioBean"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
    com.mediateca.beans.UsuarioBean usuario = (com.mediateca.beans.UsuarioBean) session.getAttribute("usuario");
    if (usuario == null || !"ADMIN".equals(usuario.getTipo())) {
        response.sendRedirect("../login.jsp");
        return;
    }
    List<UsuarioBean> usuarios = UsuarioService.listarTodos();
    request.setAttribute("usuarios", usuarios);
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Gestion de Usuarios</title>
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
                <h1>Gestion de Usuarios</h1>
                <span>Bienvenido, ${sessionScope.usuario.nombre}</span>
            </div>
            
            <div class="container">
                <div class="formulario">
                    <h3>Registrar Nuevo Usuario</h3>
                    <form action="../UsuarioServlet" method="post">
                        <input type="hidden" name="accion" value="insertar">
                        <label>Nombre:</label>
                        <input type="text" name="nombre" required>
                        
                        <label>Email:</label>
                        <input type="email" name="email" required>
                        
                        <label>Contraseña:</label>
                        <input type="password" name="contrasena" required>
                        
                        <label>Tipo:</label>
                        <select name="tipo">
                            <option value="ALUMNO">Alumno</option>
                            <option value="PROFESOR">Profesor</option>
                            <option value="EMPLEADO">Empleado</option>
                            <option value="ADMIN">Administrador</option>
                        </select>
                        
                        <label>Carrera:</label>
                        <input type="text" name="carrera">
                        
                        <label>Telefono:</label>
                        <input type="text" name="telefono">
                        
                        <input type="submit" value="Registrar Usuario">
                    </form>
                </div>
                
                <div class="tabla">
                    <h3>Listado de Usuarios</h3>
                    <table border="1">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Nombre</th>
                                <th>Email</th>
                                <th>Tipo</th>
                                <th>Carrera</th>
                                <th>Telefono</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="u" items="${usuarios}">
                                <tr>
                                    <td>${u.idUsuario}</td>
                                    <td>${u.nombre}</td>
                                    <td>${u.email}</td>
                                    <td>${u.tipo}</td>
                                    <td>${u.carrera}</td>
                                    <td>${u.telefono}</td>
                                    <td>
                                        <a href="../UsuarioServlet?accion=editar&id=${u.idUsuario}">Editar</a>
                                        <a href="../UsuarioServlet?accion=eliminar&id=${u.idUsuario}" onclick="return confirm('¿Eliminar este usuario?')">Eliminar</a>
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