package com.mediateca.servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.mediateca.service.ConfiguracionService;

public class ConfiguracionServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        double moraPorDia = Double.parseDouble(request.getParameter("moraPorDia"));
        int maxPrestamos = Integer.parseInt(request.getParameter("maxPrestamos"));
        
        boolean exito1 = ConfiguracionService.actualizarMoraPorDia(moraPorDia);
        boolean exito2 = ConfiguracionService.actualizarMaxPrestamos(maxPrestamos);
        
        if (exito1 && exito2) {
            response.sendRedirect("admin/configuracion.jsp?success=1");
        } else {
            response.sendRedirect("admin/configuracion.jsp?error=1");
        }
    }
}