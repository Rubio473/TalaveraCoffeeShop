package coffeshop.datos;

import java.sql.*;
import java.util.ArrayList;

public class BaseDatos {
    private Connection conexion;

    
    public BaseDatos(Connection conexion) {
        this.conexion = conexion;
    }

    
    public ArrayList<String[]> consultar(String tabla, String campos, String condicion) {
        ArrayList<String[]> resultados = new ArrayList<>();
        String sql = (campos == null) ? "SELECT * FROM " + tabla : "SELECT " + campos + " FROM " + tabla;
        if (condicion != null && !condicion.isEmpty()) {
            sql += " WHERE " + condicion;
        }

        try (PreparedStatement stmt = conexion.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            ResultSetMetaData rsmd = rs.getMetaData();
            int numColumnas = rsmd.getColumnCount();

            while (rs.next()) {
                String[] fila = new String[numColumnas];
                for (int i = 1; i <= numColumnas; i++) {
                    fila[i - 1] = rs.getString(i);
                }
                resultados.add(fila);
            }
        } catch (SQLException e) {
            System.err.println("❌ Error al consultar registros: " + e.getMessage());
        }
        return resultados;
    }
    
 
    public ArrayList<String[]> consultar(String tabla, String campos, String condicion, Object parametro) {
        ArrayList<String[]> resultados = new ArrayList<>();
        String sql = (campos == null) ? "SELECT * FROM " + tabla : "SELECT " + campos + " FROM " + tabla;
        if (condicion != null && !condicion.isEmpty()) {
            sql += " WHERE " + condicion;
        }

        try (PreparedStatement stmt = conexion.prepareStatement(sql)) {
            
            
            if (parametro != null) {
                stmt.setObject(1, parametro);
            }

            try (ResultSet rs = stmt.executeQuery()) {
                ResultSetMetaData rsmd = rs.getMetaData();
                int numColumnas = rsmd.getColumnCount();

                while (rs.next()) {
                    String[] fila = new String[numColumnas];
                    for (int i = 1; i <= numColumnas; i++) {
                        fila[i - 1] = rs.getString(i); 
                    }
                    resultados.add(fila);
                }
            }
        } catch (SQLException e) {
            System.err.println("❌ Error al consultar registros con parámetro: " + e.getMessage());
        }
        return resultados;
    }
}
