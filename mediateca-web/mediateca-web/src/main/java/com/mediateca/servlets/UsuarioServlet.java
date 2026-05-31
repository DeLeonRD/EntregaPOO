package com.mediateca.servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.mediateca.service.UsuarioService;
import com.mediateca.beans.UsuarioBean;

public class UsuarioServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        
        if ("insertar".equals(accion)) {
            UsuarioBean usuario = new UsuarioBean();
            usuario.setNombre(request.getParameter("nombre"));
            usuario.setEmail(request.getParameter("email"));
            usuario.setContrasena(request.getParameter("contrasena"));
            usuario.setTipo(request.getParameter("tipo"));
            usuario.setCarrera(request.getParameter("carrera"));
            usuario.setTelefono(request.getParameter("telefono"));
            
            UsuarioService.insertar(usuario);
            response.sendRedirect("admin/usuarios.jsp");
        } else if ("actualizar".equals(accion)) {
            UsuarioBean usuario = new UsuarioBean();
            usuario.setIdUsuario(Integer.parseInt(request.getParameter("id")));
            usuario.setNombre(request.getParameter("nombre"));
            usuario.setEmail(request.getParameter("email"));
            usuario.setTipo(request.getParameter("tipo"));
            usuario.setCarrera(request.getParameter("carrera"));
            usuario.setTelefono(request.getParameter("telefono"));
            
            UsuarioService.actualizar(usuario);
            response.sendRedirect("admin/usuarios.jsp");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        
        if ("eliminar".equals(accion)) {
            int id = Integer.parseInt(request.getParameter("id"));
            UsuarioService.eliminar(id);
            response.sendRedirect("admin/usuarios.jsp");
        } else if ("editar".equals(accion)) {
            int id = Integer.parseInt(request.getParameter("id"));
            UsuarioBean usuario = UsuarioService.obtenerPorId(id);
            request.setAttribute("usuario", usuario);
            request.getRequestDispatcher("admin/editarUsuario.jsp").forward(request, response);
        }
    }
}