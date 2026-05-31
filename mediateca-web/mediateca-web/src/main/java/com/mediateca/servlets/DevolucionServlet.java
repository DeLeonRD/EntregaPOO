package com.mediateca.servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.mediateca.service.PrestamoService;

public class DevolucionServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int idPrestamo = Integer.parseInt(request.getParameter("idPrestamo"));
        int idMaterial = Integer.parseInt(request.getParameter("idMaterial"));
        
        boolean exito = PrestamoService.registrarDevolucion(idPrestamo, idMaterial);
        
        if (exito) {
            response.sendRedirect("docente/devolucion.jsp?success=1");
        } else {
            response.sendRedirect("docente/devolucion.jsp?error=1");
        }
    }
}