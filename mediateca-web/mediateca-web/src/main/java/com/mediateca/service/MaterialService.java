package com.mediateca.service;

import com.mediateca.db.DatabaseConnection;
import com.mediateca.beans.MaterialBean;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MaterialService {

    public static boolean existeMaterial(int idMaterial) {
        String sql = "SELECT COUNT(*) FROM material WHERE id = ?";
        try (Connection conn = DatabaseConnection.getInstancia().getConexion();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, idMaterial);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public static boolean tieneDisponibilidad(int idMaterial) {
        String sql = "SELECT cantidad_disponible FROM material WHERE id = ?";
        try (Connection conn = DatabaseConnection.getInstancia().getConexion();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, idMaterial);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt("cantidad_disponible") > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public static int getCantidadDisponible(int idMaterial) {
        String sql = "SELECT cantidad_disponible FROM material WHERE id = ?";
        try (Connection conn = DatabaseConnection.getInstancia().getConexion();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, idMaterial);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt("cantidad_disponible");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public static boolean reducirDisponibilidad(int idMaterial) {
        String sql = "UPDATE material SET cantidad_disponible = cantidad_disponible - 1 WHERE id = ? AND cantidad_disponible > 0";
        try (Connection conn = DatabaseConnection.getInstancia().getConexion();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, idMaterial);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public static boolean aumentarDisponibilidad(int idMaterial) {
        String sql = "UPDATE material SET cantidad_disponible = cantidad_disponible + 1 WHERE id = ?";
        try (Connection conn = DatabaseConnection.getInstancia().getConexion();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, idMaterial);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public static List<MaterialBean> listarTodos() {
        List<MaterialBean> materiales = new ArrayList<>();
        String sql = "SELECT id, titulo, tipo, autor, anio_publicacion, ubicacion, cantidad_total, cantidad_disponible FROM material ORDER BY titulo";
        try (Connection conn = DatabaseConnection.getInstancia().getConexion();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                MaterialBean m = new MaterialBean();
                m.setId(rs.getInt("id"));
                m.setTitulo(rs.getString("titulo"));
                m.setTipo(rs.getString("tipo"));
                m.setAutor(rs.getString("autor"));
                m.setAnioPublicacion(rs.getInt("anio_publicacion"));
                m.setUbicacion(rs.getString("ubicacion"));
                m.setCantidadTotal(rs.getInt("cantidad_total"));
                m.setCantidadDisponible(rs.getInt("cantidad_disponible"));
                materiales.add(m);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return materiales;
    }

    public static List<MaterialBean> listarDisponibles() {
        List<MaterialBean> materiales = new ArrayList<>();
        String sql = "SELECT id, titulo, tipo, autor, cantidad_disponible FROM material WHERE cantidad_disponible > 0 ORDER BY titulo";
        try (Connection conn = DatabaseConnection.getInstancia().getConexion();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                MaterialBean m = new MaterialBean();
                m.setId(rs.getInt("id"));
                m.setTitulo(rs.getString("titulo"));
                m.setTipo(rs.getString("tipo"));
                m.setAutor(rs.getString("autor"));
                m.setCantidadDisponible(rs.getInt("cantidad_disponible"));
                materiales.add(m);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return materiales;
    }

    public static MaterialBean obtenerPorId(int id) {
        String sql = "SELECT id, titulo, tipo, autor, anio_publicacion, ubicacion, cantidad_total, cantidad_disponible FROM material WHERE id = ?";
        try (Connection conn = DatabaseConnection.getInstancia().getConexion();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                MaterialBean m = new MaterialBean();
                m.setId(rs.getInt("id"));
                m.setTitulo(rs.getString("titulo"));
                m.setTipo(rs.getString("tipo"));
                m.setAutor(rs.getString("autor"));
                m.setAnioPublicacion(rs.getInt("anio_publicacion"));
                m.setUbicacion(rs.getString("ubicacion"));
                m.setCantidadTotal(rs.getInt("cantidad_total"));
                m.setCantidadDisponible(rs.getInt("cantidad_disponible"));
                return m;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public static boolean insertar(MaterialBean material) {
        String sql = "INSERT INTO material (titulo, tipo, autor, anio_publicacion, ubicacion, cantidad_total, cantidad_disponible) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DatabaseConnection.getInstancia().getConexion();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, material.getTitulo());
            pstmt.setString(2, material.getTipo());
            pstmt.setString(3, material.getAutor());
            pstmt.setInt(4, material.getAnioPublicacion());
            pstmt.setString(5, material.getUbicacion());
            pstmt.setInt(6, material.getCantidadTotal());
            pstmt.setInt(7, material.getCantidadDisponible());
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public static boolean actualizar(MaterialBean material) {
        String sql = "UPDATE material SET titulo = ?, tipo = ?, autor = ?, anio_publicacion = ?, ubicacion = ?, cantidad_total = ?, cantidad_disponible = ? WHERE id = ?";
        try (Connection conn = DatabaseConnection.getInstancia().getConexion();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, material.getTitulo());
            pstmt.setString(2, material.getTipo());
            pstmt.setString(3, material.getAutor());
            pstmt.setInt(4, material.getAnioPublicacion());
            pstmt.setString(5, material.getUbicacion());
            pstmt.setInt(6, material.getCantidadTotal());
            pstmt.setInt(7, material.getCantidadDisponible());
            pstmt.setInt(8, material.getId());
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public static boolean eliminar(int id) {
        String sql = "DELETE FROM material WHERE id = ?";
        try (Connection conn = DatabaseConnection.getInstancia().getConexion();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public static List<MaterialBean> buscarMateriales(String titulo, String tipo) {
        List<MaterialBean> materiales = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT id, titulo, tipo, autor, cantidad_disponible FROM material WHERE 1=1");
        
        if (titulo != null && !titulo.isEmpty()) {
            sql.append(" AND titulo LIKE ?");
        }
        if (tipo != null && !tipo.isEmpty() && !"-- Todos --".equals(tipo)) {
            sql.append(" AND tipo = ?");
        }
        
        try (Connection conn = DatabaseConnection.getInstancia().getConexion();
             PreparedStatement pstmt = conn.prepareStatement(sql.toString())) {
            
            int index = 1;
            if (titulo != null && !titulo.isEmpty()) {
                pstmt.setString(index++, "%" + titulo + "%");
            }
            if (tipo != null && !tipo.isEmpty() && !"-- Todos --".equals(tipo)) {
                pstmt.setString(index++, tipo);
            }
            
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                MaterialBean m = new MaterialBean();
                m.setId(rs.getInt("id"));
                m.setTitulo(rs.getString("titulo"));
                m.setTipo(rs.getString("tipo"));
                m.setAutor(rs.getString("autor"));
                m.setCantidadDisponible(rs.getInt("cantidad_disponible"));
                materiales.add(m);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return materiales;
    }
}