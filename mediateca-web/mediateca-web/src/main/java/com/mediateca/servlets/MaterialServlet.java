package com.mediateca.servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.mediateca.service.MaterialService;
import com.mediateca.beans.MaterialBean;

public class MaterialServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        
        if ("insertar".equals(accion)) {
            MaterialBean material = new MaterialBean();
            material.setTitulo(request.getParameter("titulo"));
            material.setTipo(request.getParameter("tipo"));
            material.setAutor(request.getParameter("autor"));
            material.setAnioPublicacion(Integer.parseInt(request.getParameter("anioPublicacion")));
            material.setUbicacion(request.getParameter("ubicacion"));
            material.setCantidadTotal(Integer.parseInt(request.getParameter("cantidadTotal")));
            material.setCantidadDisponible(Integer.parseInt(request.getParameter("cantidadTotal")));
            
            MaterialService.insertar(material);
            response.sendRedirect("admin/materiales.jsp");
        } else if ("actualizar".equals(accion)) {
            MaterialBean material = new MaterialBean();
            material.setId(Integer.parseInt(request.getParameter("id")));
            material.setTitulo(request.getParameter("titulo"));
            material.setTipo(request.getParameter("tipo"));
            material.setAutor(request.getParameter("autor"));
            material.setAnioPublicacion(Integer.parseInt(request.getParameter("anioPublicacion")));
            material.setUbicacion(request.getParameter("ubicacion"));
            material.setCantidadTotal(Integer.parseInt(request.getParameter("cantidadTotal")));
            material.setCantidadDisponible(Integer.parseInt(request.getParameter("cantidadDisponible")));
            
            MaterialService.actualizar(material);
            response.sendRedirect("admin/materiales.jsp");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        
        if ("eliminar".equals(accion)) {
            int id = Integer.parseInt(request.getParameter("id"));
            MaterialService.eliminar(id);
            response.sendRedirect("admin/materiales.jsp");
        } else if ("editar".equals(accion)) {
            int id = Integer.parseInt(request.getParameter("id"));
            MaterialBean material = MaterialService.obtenerPorId(id);
            request.setAttribute("material", material);
            request.getRequestDispatcher("admin/editarMaterial.jsp").forward(request, response);
        }
    }
}