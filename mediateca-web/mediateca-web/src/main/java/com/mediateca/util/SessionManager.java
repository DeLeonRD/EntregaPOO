package com.mediateca.util;

import com.mediateca.beans.UsuarioBean;

public class SessionManager {

    private static UsuarioBean usuarioActual = null;

    public static void iniciarSesion(UsuarioBean usuario) {
        usuarioActual = usuario;
        System.out.println("Sesión iniciada para: " + usuario.getNombre() + " (" + usuario.getTipo() + ")");
    }

    public static void cerrarSesion() {
        if (usuarioActual != null) {
            System.out.println("Sesión cerrada para: " + usuarioActual.getNombre());
            usuarioActual = null;
        }
    }

    public static UsuarioBean getUsuarioActual() {
        return usuarioActual;
    }

    public static boolean haySesionActiva() {
        return usuarioActual != null;
    }

    public static String getTipoUsuarioActual() {
        return usuarioActual != null ? usuarioActual.getTipo() : null;
    }

    public static int getIdUsuarioActual() {
        return usuarioActual != null ? usuarioActual.getIdUsuario() : -1;
    }

    public static String getNombreUsuarioActual() {
        return usuarioActual != null ? usuarioActual.getNombre() : null;
    }
}