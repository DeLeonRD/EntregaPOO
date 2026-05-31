<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mediateca.service.MaterialService"%>
<%@page import="com.mediateca.beans.MaterialBean"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
    String idParam = request.getParameter("id");
    MaterialBean materialSeleccionado = null;
    
    if (idParam != null && !idParam.isEmpty()) {
        int id = Integer.parseInt(idParam);
        materialSeleccionado = MaterialService.obtenerPorId(id);
        request.setAttribute("material", materialSeleccionado);
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Catálogo - Mediateca Don Bosco</title>
        <link rel="stylesheet" href="css/styles.css">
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
            .detalle-material {
                margin-top: 30px;
                background: #081437;
                padding: 20px;
                border-radius: 10px;
                border: 1px solid #0066cc;
                display: none;
            }
            .detalle-material.visible {
                display: block;
            }
            .detalle-material h3 {
                color: #0078ff;
                margin-bottom: 15px;
            }
            .detalle-material p {
                margin: 10px 0;
            }
            .disponible {
                color: #00ff00;
                font-weight: bold;
            }
            .no-disponible {
                color: #ff0000;
                font-weight: bold;
            }
        </style>
        <script>
            let materialTimeout;
            let ignoreBlur = false;
            
            function buscarMateriales() {
                const input = document.getElementById('buscarTitulo');
                const termino = input.value;
                const resultados = document.getElementById('resultadosMateriales');
                
                if (termino.length < 2) {
                    resultados.style.display = 'none';
                    return;
                }
                
                clearTimeout(materialTimeout);
                materialTimeout = setTimeout(function() {
                    fetch('BuscarServlet?tipo=material&termino=' + encodeURIComponent(termino))
                        .then(response => response.json())
                        .then(data => {
                            resultados.innerHTML = '';
                            if (data.length === 0) {
                                resultados.innerHTML = '<div>No se encontraron materiales</div>';
                            } else {
                                const titulosVistos = [];
                                data.forEach(function(m) {
                                    const nombreCompleto = m.nombre;
                                    if (!titulosVistos.includes(nombreCompleto)) {
                                        titulosVistos.push(nombreCompleto);
                                        const div = document.createElement('div');
                                        div.textContent = nombreCompleto;
                                        div.setAttribute('data-id', m.id);
                                        div.setAttribute('data-titulo', nombreCompleto);
                                        div.onmouseenter = function() {
                                            ignoreBlur = true;
                                        };
                                        div.onmouseleave = function() {
                                            ignoreBlur = false;
                                        };
                                        div.onclick = function(e) {
                                            e.preventDefault();
                                            const id = this.getAttribute('data-id');
                                            window.location.href = 'catalogo.jsp?id=' + id;
                                        };
                                        resultados.appendChild(div);
                                    }
                                });
                            }
                            resultados.style.display = 'block';
                        });
                }, 300);
            }
            
            function ocultarResultados() {
                setTimeout(function() {
                    if (!ignoreBlur) {
                        document.getElementById('resultadosMateriales').style.display = 'none';
                    }
                }, 200);
            }
        </script>
    </head>
    <body>
        <div class="header">
            <h1>Catálogo en Línea</h1>
            <a href="login.jsp">Iniciar Sesión</a>
        </div>
        
        <div class="container">
            <div class="formulario">
                <h3>Buscar Material</h3>
                <div class="buscador">
                    <input type="text" id="buscarTitulo" placeholder="Escriba el título del material..." autocomplete="off" onkeyup="buscarMateriales()" onblur="ocultarResultados()">
                    <div id="resultadosMateriales" class="resultados-busqueda"></div>
                </div>
            </div>
            
            <div class="detalle-material ${not empty material ? 'visible' : ''}">
                <c:if test="${not empty material}">
                    <h3>${material.titulo}</h3>
                    <p><strong>Tipo:</strong> ${material.tipo}</p>
                    <p><strong>Autor:</strong> ${material.autor != null ? material.autor : "No especificado"}</p>
                    <p><strong>Año de Publicación:</strong> ${material.anioPublicacion}</p>
                    <p><strong>Ubicación:</strong> ${material.ubicacion != null ? material.ubicacion : "No especificada"}</p>
                    <p><strong>Cantidad Total:</strong> ${material.cantidadTotal}</p>
                    <p><strong>Cantidad Disponible:</strong> ${material.cantidadDisponible}</p>
                    <p><strong>Disponibilidad:</strong> 
                        <c:choose>
                            <c:when test="${material.cantidadDisponible > 0}">
                                <span class="disponible">Disponible</span>
                            </c:when>
                            <c:otherwise>
                                <span class="no-disponible">No disponible</span>
                            </c:otherwise>
                        </c:choose>
                    </p>
                </c:if>
            </div>
            
            <c:if test="${empty material}">
                <div class="detalle-material" style="display: block; text-align: center;">
                    <p>Escriba el título de un material en el buscador para ver su información completa.</p>
                </div>
            </c:if>
        </div>
    </body>
</html>