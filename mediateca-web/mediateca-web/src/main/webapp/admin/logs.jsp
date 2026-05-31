<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.io.*"%>
<%@page import="java.util.*"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
    com.mediateca.beans.UsuarioBean usuario = (com.mediateca.beans.UsuarioBean) session.getAttribute("usuario");
    if (usuario == null || !"ADMIN".equals(usuario.getTipo())) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    List<String> logs = new ArrayList<>();
    File logDir = new File("logs");
    if (logDir.exists() && logDir.isDirectory()) {
        File[] logFiles = logDir.listFiles();
        if (logFiles != null) {
            Arrays.sort(logFiles, (f1, f2) -> Long.compare(f2.lastModified(), f1.lastModified()));
            for (File file : logFiles) {
                if (file.getName().endsWith(".log")) {
                    logs.add(file.getName());
                }
            }
        }
    }
    request.setAttribute("logs", logs);
    
    String contenido = "";
    String archivoSeleccionado = request.getParameter("archivo");
    if (archivoSeleccionado != null && !archivoSeleccionado.isEmpty()) {
        File logFile = new File("logs", archivoSeleccionado);
        if (logFile.exists()) {
            StringBuilder sb = new StringBuilder();
            try (BufferedReader br = new BufferedReader(new FileReader(logFile))) {
                String linea;
                while ((linea = br.readLine()) != null) {
                    sb.append(linea).append("\n");
                }
            }
            contenido = sb.toString();
        }
    }
    request.setAttribute("contenido", contenido);
    request.setAttribute("archivoSeleccionado", archivoSeleccionado);
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Logs del Sistema</title>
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
            <a href="logs.jsp">Ver Logs</a>
            <a href="../LogoutServlet">Cerrar Sesión</a>
        </div>
        
        <div class="contenido-principal">
            <div class="header">
                <h1>Logs del Sistema</h1>
                <span>Bienvenido, ${sessionScope.usuario.nombre}</span>
            </div>
            
            <div class="container">
                <div class="formulario">
                    <h3>Archivos de Log</h3>
                    <form action="logs.jsp" method="get">
                        <label>Seleccionar archivo:</label>
                        <select name="archivo" onchange="this.form.submit()">
                            <option value="">-- Seleccione --</option>
                            <c:forEach var="log" items="${logs}">
                                <option value="${log}" ${log == archivoSeleccionado ? 'selected' : ''}>${log}</option>
                            </c:forEach>
                        </select>
                    </form>
                </div>
                
                <c:if test="${not empty contenido}">
                    <div class="tabla">
                        <h3>Contenido de: ${archivoSeleccionado}</h3>
                        <textarea rows="25" readonly style="width:100%; font-family:monospace; background-color:#0a1a45; color:#ffffff; border:1px solid #0066cc;">${contenido}</textarea>
                    </div>
                </c:if>
                
                <c:if test="${empty contenido and not empty archivoSeleccionado}">
                    <div class="error">No se pudo leer el archivo de log</div>
                </c:if>
                
                <c:if test="${empty logs}">
                    <div class="error">No hay archivos de log disponibles</div>
                </c:if>
            </div>
        </div>
    </body>
</html>