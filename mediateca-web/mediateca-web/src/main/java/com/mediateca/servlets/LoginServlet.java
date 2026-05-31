package com.mediateca.servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.mediateca.service.UsuarioService;
import com.mediateca.beans.UsuarioBean;

public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (UsuarioService.validarCredenciales(email, password)) {
            UsuarioBean usuario = UsuarioService.obtenerPorEmail(email);
            HttpSession session = request.getSession();
            session.setAttribute("usuario", usuario);

            String tipo = usuario.getTipo();
            if ("ADMIN".equals(tipo)) {
                response.sendRedirect("admin/dashboard.jsp");
            } else if ("PROFESOR".equals(tipo) || "EMPLEADO".equals(tipo)) {
                response.sendRedirect("docente/dashboard.jsp");
            } else if ("ALUMNO".equals(tipo)) {
                response.sendRedirect("alumno/dashboard.jsp");
            } else {
                response.sendRedirect("login.jsp?error=rol_no_valido");
            }
        } else {
            response.sendRedirect("login.jsp?error=credenciales_incorrectas");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }
}