<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.mediateca.service.PrestamoService"%>
<%@page import="com.mediateca.service.ConfiguracionService"%>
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
    
    String error = request.getParameter("error");
    String success = request.getParameter("success");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Registrar Prestamo</title>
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
            .prestamo-pendiente {
                margin-top: 30px;
                background: #081437;
                padding: 20px;
                border-radius: 10px;
                border: 1px solid #0066cc;
            }
        </style>
        <script>
            let materialTimeout, usuarioTimeout;
            let materialSeleccionado = false;
            let usuarioSeleccionado = false;
            
            function buscarMateriales() {
                const input = document.getElementById('buscarMaterial');
                const termino = input.value;
                const resultados = document.getElementById('resultadosMaterial');
                
                if (termino.length < 1) {
                    resultados.style.display = 'none';
                    return;
                }
                
                clearTimeout(materialTimeout);
                materialTimeout = setTimeout(function() {
                    fetch('../BuscarServlet?tipo=material&termino=' + encodeURIComponent(termino))
                        .then(response => response.json())
                        .then(data => {
                            resultados.innerHTML = '';
                            if (data.length === 0) {
                                resultados.innerHTML = '<div>No se encontraron materiales</div>';
                            } else {
                                data.forEach(function(m) {
                                    const div = document.createElement('div');
                                    div.textContent = m.nombre;
                                    div.setAttribute('data-id', m.id);
                                    div.setAttribute('data-nombre', m.nombre);
                                    div.onclick = function(e) {
                                        e.preventDefault();
                                        document.getElementById('idMaterial').value = this.getAttribute('data-id');
                                        document.getElementById('buscarMaterial').value = this.getAttribute('data-nombre');
                                        document.getElementById('resultadosMaterial').style.display = 'none';
                                        materialSeleccionado = true;
                                    };
                                    resultados.appendChild(div);
                                });
                            }
                            resultados.style.display = 'block';
                        });
                }, 300);
            }
            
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
                                        document.getElementById('resultadosUsuario').style.display = 'none';
                                        usuarioSeleccionado = true;
                                        cargarPrestamosUsuario(this.getAttribute('data-id'));
                                    };
                                    resultados.appendChild(div);
                                });
                            }
                            resultados.style.display = 'block';
                        });
                }, 300);
            }
            
            function cargarPrestamosUsuario(idUsuario) {
                if (!idUsuario) return;
                fetch('../PrestamoServlet?accion=buscarPorUsuario&idUsuario=' + idUsuario)
                    .then(response => response.json())
                    .then(data => {
                        const tbody = document.querySelector('#tablaPrestamosPendientes tbody');
                        tbody.innerHTML = '';
                        if (data.length === 0) {
                            tbody.innerHTML = '<tr><td colspan="6">No tiene prestamos activos</td></tr>';
                        } else {
                            data.forEach(function(p) {
                                const row = tbody.insertRow();
                                row.insertCell(0).textContent = p.id;
                                row.insertCell(1).textContent = p.material;
                                row.insertCell(2).textContent = p.tipo;
                                row.insertCell(3).textContent = p.fechaPrestamo;
                                row.insertCell(4).textContent = p.fechaEsperada;
                                row.insertCell(5).textContent = p.estado;
                            });
                        }
                    });
            }
            
            function validarFormulario() {
                if (!materialSeleccionado) {
                    alert('Por favor seleccione un material de la lista');
                    return false;
                }
                if (!usuarioSeleccionado) {
                    alert('Por favor seleccione un usuario de la lista');
                    return false;
                }
                return true;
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
                <h1>Registrar Prestamo</h1>
                <span>Bienvenido, ${sessionScope.usuario.nombre}</span>
            </div>
            
            <div class="container">
                <div class="formulario">
                    <h3>Nuevo Prestamo</h3>
                    
                    <% if ("limite".equals(error)) { %>
                        <div class="error">El usuario ha alcanzado el limite de prestamos activos</div>
                    <% } else if ("mora".equals(error)) { %>
                        <div class="error">El usuario tiene mora pendiente. No puede realizar nuevos prestamos</div>
                    <% } else if ("disponibilidad".equals(error)) { %>
                        <div class="error">El material no tiene disponibilidad</div>
                    <% } else if ("error".equals(error)) { %>
                        <div class="error">Error al registrar el prestamo</div>
                    <% } else if ("success".equals(success)) { %>
                        <div class="success">Prestamo registrado exitosamente</div>
                    <% } %>
                    
                    <form action="../PrestamoServlet" method="post" onsubmit="return validarFormulario()">
                        <input type="hidden" name="accion" value="registrar">
                        <input type="hidden" name="idMaterial" id="idMaterial">
                        <input type="hidden" name="idUsuario" id="idUsuario">
                        <input type="hidden" name="diasPrestamo" value="7">
                        
                        <label>Buscar Material:</label>
                        <div class="buscador">
                            <input type="text" id="buscarMaterial" placeholder="Escriba para buscar material..." autocomplete="off" onkeyup="buscarMateriales()">
                            <div id="resultadosMaterial" class="resultados-busqueda"></div>
                        </div>
                        
                        <label>Buscar Usuario (Alumno/Docente):</label>
                        <div class="buscador">
                            <input type="text" id="buscarUsuario" placeholder="Escriba para buscar usuario..." autocomplete="off" onkeyup="buscarUsuarios()">
                            <div id="resultadosUsuario" class="resultados-busqueda"></div>
                        </div>
                        
                        <input type="submit" value="Registrar Prestamo">
                    </form>
                </div>
                
                <div class="prestamo-pendiente">
                    <h3>Prestamos Activos del Usuario Seleccionado</h3>
                    <div style="overflow-x: auto;">
                        <table border="1" id="tablaPrestamosPendientes">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Material</th>
                                    <th>Tipo</th>
                                    <th>Fecha Prestamo</th>
                                    <th>Fecha Esperada</th>
                                    <th>Estado</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr><td colspan="6">Seleccione un usuario para ver sus prestamos</td></tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </body>
</html>