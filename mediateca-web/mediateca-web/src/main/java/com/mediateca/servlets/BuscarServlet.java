package com.mediateca.servlets;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.mediateca.service.MaterialService;
import com.mediateca.service.UsuarioService;
import com.mediateca.beans.MaterialBean;
import com.mediateca.beans.UsuarioBean;
import org.json.JSONArray;
import org.json.JSONObject;

public class BuscarServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        String tipo = request.getParameter("tipo");
        String termino = request.getParameter("termino");
        
        JSONArray jsonArray = new JSONArray();
        
        if ("material".equals(tipo)) {
            List<MaterialBean> materiales = MaterialService.buscarMateriales(termino, null);
            for (MaterialBean m : materiales) {
                JSONObject obj = new JSONObject();
                obj.put("id", m.getId());
                obj.put("nombre", m.getTitulo() + " (" + m.getTipo() + ") - Disponibles: " + m.getCantidadDisponible());
                jsonArray.put(obj);
            }
        } else if ("usuario".equals(tipo)) {
            List<UsuarioBean> usuarios = UsuarioService.buscarUsuarios(termino);
            for (UsuarioBean u : usuarios) {
                JSONObject obj = new JSONObject();
                obj.put("id", u.getIdUsuario());
                obj.put("nombre", u.getNombre() + " (" + u.getTipo() + ") - " + u.getEmail());
                jsonArray.put(obj);
            }
        }
        
        out.print(jsonArray.toString());
        out.flush();
    }
}