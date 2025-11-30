package controlador;

import dao.UsuarioDAO;
import modelo.Usuario;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/UsuarioServlet")
public class UsuarioServlet extends HttpServlet {
	private UsuarioDAO usuarioDAO;

	@Override
	public void init() {
		usuarioDAO = new UsuarioDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String action = request.getParameter("action");
		if (action == null)
			action = "listar";

		switch (action) {
		case "listar":
			listar(request, response);
			break;
		case "buscar":
			buscar(request, response);
			break;
		case "eliminar":
			eliminar(request, response);
			break;
		default:
			listar(request, response);
		}
	}

	private void listar(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		List<Usuario> lista = usuarioDAO.listar();
		request.setAttribute("listaUsuarios", lista);
		RequestDispatcher rd = request.getRequestDispatcher("users.jsp");
		rd.forward(request, response);
	}

	private void buscar(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int id = Integer.parseInt(request.getParameter("id"));
		Usuario u = usuarioDAO.buscarPorId(id);
		request.setAttribute("usuario", u);
		RequestDispatcher rd = request.getRequestDispatcher("users.jsp");
		rd.forward(request, response);
	}

	private void eliminar(HttpServletRequest request, HttpServletResponse response) throws IOException {
		
		
		int id = Integer.parseInt(request.getParameter("id"));
		
		response.sendRedirect("UsuarioServlet?action=listar");
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		String action = request.getParameter("action");
		if ("insertar".equals(action)) {
			insertar(request, response);
		} else if ("actualizar".equals(action)) {
			actualizar(request, response);
		} else {
			response.sendRedirect("UsuarioServlet?action=listar");
		}
	}

	private void insertar(HttpServletRequest request, HttpServletResponse response) throws IOException {
		Usuario u = new Usuario();
		u.setNombre_usuario(request.getParameter("nombre"));
		u.setEmail(request.getParameter("correo"));
		u.setUsuario(request.getParameter("usuario"));
		u.setContrasena(request.getParameter("contrasena"));
		String rol = request.getParameter("rol");
		u.setId_rol("administrador".equals(rol) ? 1 : 2);
		u.setEstado("activo".equals(request.getParameter("estado")) ? 1 : 0);

		usuarioDAO.insertar(u);
		response.sendRedirect("UsuarioServlet?action=listar");
	}

	
	
	private void actualizar(HttpServletRequest request, HttpServletResponse response) throws IOException {
	    Usuario u = new Usuario();
	    u.setId_usuario(Integer.parseInt(request.getParameter("id_usuario")));
	    u.setNombre_usuario(request.getParameter("nombreUsuarioEditar"));
	    u.setEmail(request.getParameter("correoUsuarioEditar"));
	    u.setUsuario(request.getParameter("usuarioUsuarioEditar"));
	  
	    u.setContrasena(request.getParameter("passwordUsuarioEditar"));
	    u.setId_rol("administrador".equals(request.getParameter("rolUsuarioEditar")) ? 1 : 2);
	    u.setEstado("activo".equals(request.getParameter("estadoUsuarioEditar")) ? 1 : 0);
	    
	    usuarioDAO.actualizar(u);
	    
	    response.sendRedirect("UsuarioServlet?action=listar");

	} 
}
