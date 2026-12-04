package coffeshop.service;

import coffeshop.model.*;
import java.math.BigDecimal;
import java.sql.*;
import java.util.*;
import java.time.LocalDateTime;

public class BaseDatos extends ConexionBD {
    public BaseDatos(String servidor, String usuario, String clave) {
        super(servidor, "CoffeShopIntegrador", usuario, clave);
        if (getConexion() == null) throw new IllegalArgumentException("No se pudo conectar a la base.");
    }

    protected String construirURL(String servidor, String base) {
        if (servidor.equals("local")) return "jdbc:hsqldb:file:datos/CoffeShop;ifexists=true;shutdown=true";
        return "jdbc:sqlserver://" + servidor + ";databaseName=" + base + ";encrypt=true;trustServerCertificate=true";
    }

    private PreparedStatement preparar(String sql, Object... datos) throws SQLException {
        PreparedStatement s = getConexion().prepareStatement(sql);
        for (int i = 0; i < datos.length; i++) s.setObject(i + 1, datos[i]);
        return s;
    }

    public int cambiar(String sql, Object... datos) throws SQLException {
        try (PreparedStatement s = preparar(sql, datos)) {
            return s.executeUpdate();
        }
    }

    public List<String[]> consultar(String sql, Object... datos) throws SQLException {
        List<String[]> filas = new ArrayList<>();
        try (PreparedStatement s = preparar(sql, datos); ResultSet r = s.executeQuery()) {
            while (r.next()) {
                String[] fila = new String[r.getMetaData().getColumnCount()];
                for (int i = 0; i < fila.length; i++) fila[i] = r.getString(i + 1);
                filas.add(fila);
            }
        }
        return filas;
    }

    private long insertar(String sql, Object... datos) throws SQLException {
        try (PreparedStatement s = getConexion().prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            for (int i = 0; i < datos.length; i++) s.setObject(i + 1, datos[i]);
            s.executeUpdate();
            try (ResultSet r = s.getGeneratedKeys()) {
                if (!r.next()) throw new SQLException("Falta el folio.");
                return r.getLong(1);
            }
        }
    }

    public List<Producto> productos() throws SQLException {
        List<Producto> lista = new ArrayList<>();
        for (String[] r : consultar("SELECT codigo,nombre,precio,presentacion FROM Producto WHERE activo=1 ORDER BY nombre,codigo")) {
            lista.add(new Producto(r[0],r[1],new BigDecimal(r[2]),r[3]));
        }
        return lista;
    }

    public List<Venta> ventas() throws SQLException {
        List<Venta> lista = new ArrayList<>();
        for (String[] r : consultar("SELECT folio,fecha,efectivo,pago,descuento,impuesto FROM Venta ORDER BY folio")) {
            List<DetalleVenta> detalles = new ArrayList<>();
            for (String[] d : consultar("SELECT codigo,nombreVendido,cantidad,precioUnitario FROM DetalleVenta WHERE folio=? ORDER BY renglon",Long.parseLong(r[0]))) {
                detalles.add(new DetalleVenta(d[0],d[1],Integer.parseInt(d[2]),new BigDecimal(d[3])));
            }
            lista.add(new Venta(Long.parseLong(r[0]),Timestamp.valueOf(r[1]).toLocalDateTime(),detalles,new BigDecimal(r[2]),r[3],Integer.parseInt(r[4]),Integer.parseInt(r[5])));
        }
        return lista;
    }

    private void mover(String codigo, int cantidad, String tipo, Long folio) throws SQLException {
        String sql = "UPDATE Producto SET existencia=existencia+? WHERE codigo=? AND existencia+?>=0";
        if (!tipo.equals("Devolución")) sql += " AND activo=1";
        if (cambiar(sql,cantidad,codigo,cantidad)!=1) throw new SQLException("Existencia insuficiente o producto inactivo: " + codigo);
        cambiar("INSERT INTO Movimiento(codigo,cantidad,tipo,fecha,folio) VALUES(?,?,?,CURRENT_TIMESTAMP,?)",codigo,cantidad,tipo,folio);
    }

    public void movimiento(String codigo, int cantidad, String tipo) throws SQLException {
        if (cantidad == 0 || (!tipo.equals("Ajuste") && cantidad < 0)) throw new SQLException("Revisa la cantidad.");
        if (tipo.equals("Salida")) cantidad = -cantidad;
        Connection c = getConexion();
        c.setAutoCommit(false);
        try {
            mover(codigo,cantidad,tipo,null);
            c.commit();
        } catch (SQLException e) { c.rollback(); throw e; }
        finally { c.setAutoCommit(true); }
    }

    public Venta cobrar(List<DetalleVenta> detalles, BigDecimal efectivo, String pago, int descuento, int impuesto) throws SQLException {
        Connection c = getConexion();
        c.setAutoCommit(false);
        LocalDateTime fecha = LocalDateTime.now();
        try {
            long folio = insertar("INSERT INTO Venta(fecha,efectivo,pago,descuento,impuesto) VALUES(?,?,?,?,?)",Timestamp.valueOf(fecha),efectivo,pago,descuento,impuesto);
            int renglon = 1;
            for (DetalleVenta d : detalles) {
                mover(d.codigo(),-d.cantidad(),"Venta",folio);
                cambiar("INSERT INTO DetalleVenta(folio,renglon,codigo,nombreVendido,cantidad,precioUnitario) VALUES(?,?,?,?,?,?)",folio,renglon++,d.codigo(),d.nombre(),d.cantidad(),d.precio());
            }
            c.commit();
            return new Venta(folio,fecha,detalles,efectivo,pago,descuento,impuesto);
        } catch (SQLException e) { c.rollback(); throw e; }
        finally { c.setAutoCommit(true); }
    }

    public String devolver(long folio, String codigo, int cantidad, boolean completa) throws SQLException {
        Connection c = getConexion();
        c.setAutoCommit(false);
        try {
            List<String[]> venta = consultar("SELECT descuento,impuesto FROM Venta WHERE folio=?",folio);
            if (venta.isEmpty()) throw new SQLException("Folio inexistente.");
            long id = insertar("INSERT INTO Devolucion(folio,fecha,importe) VALUES(?,CURRENT_TIMESTAMP,0)",folio);
            String recibo = "Talavera Coffee Shop\nDevolución " + id + " · Venta " + folio + "\n";
            BigDecimal total = BigDecimal.ZERO;
            int lineas = 0;
            for (String[] r : consultar("SELECT codigo,nombreVendido,cantidad,devuelto,precioUnitario FROM DetalleVenta WHERE folio=? ORDER BY renglon",folio)) {
                if (!completa && !r[0].equals(codigo)) continue;
                int disponible = Integer.parseInt(r[2])-Integer.parseInt(r[3]);
                if (completa && disponible==0) continue;
                int piezas = completa ? disponible : cantidad;
                if (piezas<=0 || piezas>disponible) throw new SQLException("Cantidad superior al saldo o inválida.");
                if (cambiar("UPDATE DetalleVenta SET devuelto=devuelto+? WHERE folio=? AND codigo=? AND cantidad-devuelto>=?",piezas,folio,r[0],piezas)!=1) throw new SQLException("Cambió el saldo.");
                BigDecimal importe = Venta.unitario(new BigDecimal(r[4]),Integer.parseInt(venta.get(0)[0]),Integer.parseInt(venta.get(0)[1])).multiply(BigDecimal.valueOf(piezas));
                mover(r[0],piezas,"Devolución",folio);
                cambiar("INSERT INTO RenglonDev(id,codigo,cantidad,importe) VALUES(?,?,?,?)",id,r[0],piezas,importe);
                recibo += piezas+" x "+r[1]+"  $"+importe+"\n";
                total = total.add(importe);
                lineas++;
            }
            if (lineas==0) throw new SQLException("No hay piezas pendientes para devolver.");
            cambiar("UPDATE Devolucion SET importe=? WHERE id=?",total,id);
            c.commit();
            return recibo + "Reembolso: $" + total;
        } catch (SQLException e) { c.rollback(); throw e; }
        finally { c.setAutoCommit(true); }
    }
}
