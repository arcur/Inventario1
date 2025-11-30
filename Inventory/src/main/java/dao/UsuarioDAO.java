package dao;

import modelo.Usuario;
import util.Conexion;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;


public class UsuarioDAO {
	Connection con;
    PreparedStatement ps;
    ResultSet rs;
    

    public List<Usuario> listar() {
        List<Usuario> lista = new ArrayList<>();
        String sql = "SELECT * FROM usuarios ORDER BY id_usuario DESC";
        try { con = Conexion.getConnection();
             ps = con.prepareStatement(sql);
             rs = ps.executeQuery();
        		
            while (rs.next()) {
                Usuario u = new Usuario();
                u.setId_usuario(rs.getInt("id_usuario"));
                u.setNombre_usuario(rs.getString("nombre_usuario"));
                u.setEmail(rs.getString("email"));
                u.setUsuario(rs.getString("usuario"));
                u.setContrasena(rs.getString("contrasena"));
                u.setId_rol(rs.getInt("id_rol"));
                u.setFecha_registro(rs.getString("fecha_registro"));
                u.setEstado(rs.getInt("estado"));
                lista.add(u);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    public boolean insertar(Usuario u) {
        String sql = "INSERT INTO usuarios (nombre_usuario, email, usuario, contrasena, id_rol, fecha_registro, estado) VALUES (?, ?, ?, ?, ?, NOW(), ?)";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, u.getNombre_usuario());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getUsuario());
            ps.setString(4, u.getContrasena());
            ps.setInt(5, u.getId_rol());
            ps.setInt(6, u.getEstado());
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean actualizar(Usuario u) {
        String sql = "UPDATE usuarios SET nombre_usuario=?, email=?, usuario=?, contrasena=?, id_rol=?, estado=? WHERE id_usuario=?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, u.getNombre_usuario());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getUsuario());
            ps.setString(4, u.getContrasena());
            ps.setInt(5, u.getId_rol());
            ps.setInt(6, u.getEstado());
            ps.setInt(7, u.getId_usuario());
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Usuario buscarPorId(int id) {
        Usuario u = null;
        String sql = "SELECT * FROM usuarios WHERE id_usuario = ?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    u = new Usuario();
                    u.setId_usuario(rs.getInt("id_usuario"));
                    u.setNombre_usuario(rs.getString("nombre_usuario"));
                    u.setEmail(rs.getString("email"));
                    u.setUsuario(rs.getString("usuario"));
                    u.setContrasena(rs.getString("contrasena"));
                    u.setId_rol(rs.getInt("id_rol"));
                    u.setFecha_registro(rs.getString("fecha_registro"));
                    u.setEstado(rs.getInt("estado"));
                }
            }
        } catch (SQLException e) {
        	 e.printStackTrace();
        }
       
        return u;
    } 
    
}