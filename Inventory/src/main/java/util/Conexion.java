package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {
	private static final String URL = "jdbc:mysql://localhost:3306/db_inventory";
	private static final String USER = "root";
	private static final String PASSWORD = "root"; 
	private static final String DRIVER = "com.mysql.cj.jdbc.Driver";
	
	public static Connection getConnection() {
		Connection con  = null;
		try {
			Class.forName(DRIVER);
			con = DriverManager.getConnection(URL, USER, PASSWORD);
			System.out.println("Conexion establecida correctamente");
		} catch (ClassNotFoundException e) {
			System.out.println("Error: no se encontro el driver MySQL.");
			e.printStackTrace();
		} catch (SQLException e) {
			System.out.println("Error al conectar con la base de datos:");
            e.printStackTrace();
		}
		return con;
		
	}

}