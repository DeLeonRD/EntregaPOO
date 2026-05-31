<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Mediateca Don Bosco - Login</title>
        <link rel="stylesheet" href="css/styles.css">
    </head>
    <body>
        <div class="login-container">
            <h1>Mediateca Don Bosco</h1>
            <h2>Iniciar Sesión</h2>
            
            <c:if test="${param.error == 'credenciales_incorrectas'}">
                <div class="error">Correo o contraseña incorrectos</div>
            </c:if>
            
            <c:if test="${param.error == 'rol_no_valido'}">
                <div class="error">Rol de usuario no válido</div>
            </c:if>
            
            <form action="LoginServlet" method="post">
                <label>Correo Electrónico:</label>
                <input type="email" name="email" required>
                
                <label>Contraseña:</label>
                <input type="password" name="password" required>
                
                <input type="submit" value="Ingresar">
            </form>
            
            <p><a href="catalogo.jsp">Consultar catálogo sin iniciar sesión</a></p>
        </div>
    </body>
</html>