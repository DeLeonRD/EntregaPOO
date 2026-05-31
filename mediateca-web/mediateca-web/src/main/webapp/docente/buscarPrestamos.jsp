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
    if (!"PROFESOR".equals(tipo) && !"EMPLEADO".equals(tipo) && !"ADMIN".equals(tipo)) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    String idUsuarioParam = request.getParameter("idUsuario");
    String tipoFiltro = request.getParameter("tipo");
    
    List<Object[]> prestamos = null;
    if (idUsuarioParam != null && !idUsuarioParam.isEmpty()) {
        int idUsuario = Integer.parseInt(idUsuarioParam);
        prestamos = PrestamoService.buscarPrestamos(idUsuario, null, tipoFiltro);
    } else {
        prestamos = PrestamoService.buscarPrestamos(-1, null, tipoFiltro);
    }
    
    request.setAttribute("prestamos", prestamos);
    request.setAttribute("filtroTipo", tipoFiltro);
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Consultar Prestamos</title>
        <link rel="stylesheet" href="../css/styles.css">
        <style>
            .buscador {
                position: relative;
            }
            .resultados-busqueda {
                position: absolute;
                background: #0a1a45;
                border: 1px solid #0066cc;
                max-height: 200px;
                overflow-y: auto;
                width: 100%;
                z-index: 1000;
                display: none;
            }
            .resultados-busqueda div {
                padding: 8px;
                cursor: pointer;
                color: white;
            }
            .resultados-busqueda div:hover {
                background: #0066cc;
            }
        </style>
        <script>
            let usuarioTimeout;
            
            function buscarUsuarios() {
                const input = document.getElementById('buscarUsuario');
                const termino = input.value;
                const resultados = document.getElementById('resultadosUsuario');
                
                if (termino.length < 1) {
                    resultados.style.display = 'none';
                    return;
                }
                
                clearTimeout(usuarioTimeout);
                usuarioTimeout = setTimeout(function() {
                    fetch('../BuscarServlet?tipo=usuario&termino=' + encodeURIComponent(termino))
                        .then(response => response.json())
                        .then(data => {
                            resultados.innerHTML = '';
                            if (data.length === 0) {
                                resultados.innerHTML = '<div>No se encontraron usuarios</div>';
                            } else {
                                data.forEach(function(u) {
                                    const div = document.createElement('div');
                                    div.textContent = u.nombre;
                                    div.setAttribute('data-id', u.id);
                                    div.setAttribute('data-nombre', u.nombre);
                                    div.onclick = function(e) {
                                        e.preventDefault();
                                        document.getElementById('idUsuario').value = this.getAttribute('data-id');
                                        document.getElementById('buscarUsuario').value = this.getAttribute('data-nombre');
                                        document.getElementById('nombreUsuario').value = this.getAttribute('data-nombre');
                                        document.getElementById('resultadosUsuario').style.display = 'none';
                                        document.getElementById('formBuscar').submit();
                                    };
                                    resultados.appendChild(div);
                                });
                            }
                            resultados.style.display = 'block';
                        });
                }, 300);
            }
        </script>
    </head>
    <body>
        <div class="menu-lateral">
            <h2>Mediateca Don Bosco</h2>
            <h3>Docente / Empleado</h3>
            <a href="dashboard.jsp">Inicio</a>
            <a href="prestamo.jsp">Registrar Prestamo</a>
            <a href="devolucion.jsp">Registrar Devolucion</a>
            <a href="buscarPrestamos.jsp">Consultar Prestamos</a>
            <a href="../LogoutServlet">Cerrar Sesion</a>
        </div>
        
        <div class="contenido-principal">
            <div class="header">
                <h1>Consultar Prestamos</h1>
                <span>Bienvenido, ${sessionScope.usuario.nombre}</span>
            </div>
            
            <div class="container">
                <div class="formulario">
                    <h3>Filtrar Prestamos</h3>
                    
                    <form id="formBuscar" action="buscarPrestamos.jsp" method="get">
                        <input type="hidden" name="idUsuario" id="idUsuario">
                        <input type="hidden" name="nombreUsuario" id="nombreUsuario">
                        
                        <label>Buscar Usuario (Alumno/Docente):</label>
                        <div class="buscador">
                            <input type="text" id="buscarUsuario" placeholder="Escriba para buscar usuario..." autocomplete="off" onkeyup="buscarUsuarios()" value="<%= request.getParameter("nombreUsuario") != null ? request.getParameter("nombreUsuario") : "" %>">
                            <div id="resultadosUsuario" class="resultados-busqueda"></div>
                        </div>
                        
                        <label>Tipo de Material:</label>
                        <select name="tipo">
                            <option value="">-- Todos --</option>
                            <option value="LIBRO" ${param.tipo == 'LIBRO' ? 'selected' : ''}>Libro</option>
                            <option value="DVD" ${param.tipo == 'DVD' ? 'selected' : ''}>DVD</option>
                            <option value="REVISTA" ${param.tipo == 'REVISTA' ? 'selected' : ''}>Revista</option>
                            <option value="CD" ${param.tipo == 'CD' ? 'selected' : ''}>CD</option>
                        </select>
                        
                        <input type="submit" value="Buscar">
                    </form>
                </div>
                
                <div class="tabla">
                    <h3>Resultados</h3>
                    <table border="1">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Usuario</th>
                                <th>Tipo</th>
                                <th>Material</th>
                                <th>Fecha Prestamo</th>
                                <th>Fecha Esperada</th>
                                <th>Estado</th>
                                <th>Mora USD</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% 
                                List<Object[]> prestamosList = (List<Object[]>) request.getAttribute("prestamos");
                                if (prestamosList != null && !prestamosList.isEmpty()) {
                                    for (Object[] p : prestamosList) {
                            %>
                                <tr>
                                    <td><%= p[0] %></td>
                                    <td><%= p[2] %></td>
                                    <td><%= p[3] %></td>
                                    <td><%= p[4] %></td>
                                    <td><%= p[5] %></td>
                                    <td><%= p[6] %></td>
                                    <td><%= p[7] %></td>
                                    <td>$<%= p[8] %></td>
                                </tr>
                            <% 
                                    }
                                } else {
                            %>
                                <tr>
                                    <td colspan="8">No se encontraron prestamos</td
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </body>
</html>