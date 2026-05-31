package com.mediateca.servlets;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.mediateca.service.PrestamoService;
import com.mediateca.service.MaterialService;
import com.mediateca.service.ConfiguracionService;
import org.json.JSONArray;
import org.json.JSONObject;

public class PrestamoServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        
        if ("registrar".equals(accion)) {
            int idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
            int idMaterial = Integer.parseInt(request.getParameter("idMaterial"));
            int diasPrestamo = Integer.parseInt(request.getParameter("diasPrestamo"));
            
            if (!MaterialService.tieneDisponibilidad(idMaterial)) {
                response.sendRedirect("docente/prestamo.jsp?error=disponibilidad");
                return;
            }
            
            if (PrestamoService.usuarioTieneMora(idUsuario)) {
                response.sendRedirect("docente/prestamo.jsp?error=mora");
                return;
            }
            
            int prestamosActivos = PrestamoService.contarPrestamosActivos(idUsuario);
            int maxPrestamos = ConfiguracionService.getMaxEjemplaresPrestamo();
            
            if (prestamosActivos >= maxPrestamos) {
                response.sendRedirect("docente/prestamo.jsp?error=limite");
                return;
            }
            
            boolean exito = PrestamoService.crearPrestamo(idUsuario, idMaterial, diasPrestamo);
            
            if (exito) {
                response.sendRedirect("docente/prestamo.jsp?success=1");
            } else {
                response.sendRedirect("docente/prestamo.jsp?error=error");
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");
        
        if ("buscar".equals(accion)) {
            String tipo = request.getParameter("tipo");
            request.setAttribute("tipo", tipo);
            request.getRequestDispatcher("docente/buscarPrestamos.jsp").forward(request, response);
        } else if ("buscarPorUsuario".equals(accion)) {
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            PrintWriter out = response.getWriter();
            
            int idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
            List<Object[]> prestamos = PrestamoService.buscarPrestamos(idUsuario, null, null);
            
            JSONArray jsonArray = new JSONArray();
            for (Object[] p : prestamos) {
                JSONObject obj = new JSONObject();
                obj.put("id", p[0]);
                obj.put("material", p[4]);
                obj.put("tipo", p[3]);
                obj.put("fechaPrestamo", p[5]);
                obj.put("fechaEsperada", p[6]);
                obj.put("estado", p[7]);
                jsonArray.put(obj);
            }
            out.print(jsonArray.toString());
            out.flush();
        }
    }
}