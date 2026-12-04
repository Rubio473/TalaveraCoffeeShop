package coffeshop.service;

import coffeshop.model.*;
import java.io.IOException;
import java.math.*;
import java.time.*;
import java.util.*;

public class CajaService {
    public final BaseDatos bd;
    public int descuento, impuesto;
    private final List<Producto> productos;
    private final List<Venta> ventas;
    private final List<DetalleVenta> carrito = new ArrayList<>();

    public CajaService(BaseDatos bd) throws java.sql.SQLException {
        this.bd = bd;
        productos = bd.productos();
        ventas = bd.ventas();
    }
    public List<Producto> productos() { return List.copyOf(productos); }
    public List<DetalleVenta> carrito() { return List.copyOf(carrito); }
    public List<Venta> ventas() { return List.copyOf(ventas); }
    public void recargar() throws java.sql.SQLException {
        productos.clear();
        productos.addAll(bd.productos());
    }
    public void agregarProducto(String codigo, String nombre, String precio) throws java.sql.SQLException {
        bd.cambiar("INSERT INTO Producto(codigo,nombre,precio) VALUES(?,?,?)",validarCodigo(codigo),validarTexto(nombre,"Nombre"),validarDinero(precio,true));
        recargar();
    }
    public void modificarProducto(String codigo, String nombre, String precio) throws java.sql.SQLException {
        for (DetalleVenta d : carrito) if (d.codigo().equals(codigo)) throw new IllegalArgumentException("Quita primero el producto de la venta.");
        bd.cambiar("UPDATE Producto SET nombre=?,precio=? WHERE codigo=?",validarTexto(nombre,"Nombre"),validarDinero(precio,true),codigo);
        recargar();
    }
    public void agregarAlCarrito(Producto producto, String textoCantidad) {
        if (producto == null) throw new IllegalArgumentException("Selecciona un producto.");
        int cantidad;
        try { cantidad = Integer.parseInt(textoCantidad.trim()); }
        catch (RuntimeException ex) { throw new IllegalArgumentException("La cantidad debe ser un número entero mayor que cero."); }
        if (cantidad < 1) throw new IllegalArgumentException("La cantidad debe ser un número entero mayor que cero.");
        Producto actual = productos.stream().filter(p -> p.codigo().equals(producto.codigo())).findFirst()
            .orElseThrow(() -> new IllegalArgumentException("El producto ya no está en el catálogo."));
        for (int i = 0; i < carrito.size(); i++) {
            DetalleVenta d = carrito.get(i);
            if (d.codigo().equals(actual.codigo())) {
                int suma;
                try { suma = Math.addExact(d.cantidad(), cantidad); }
                catch (ArithmeticException ex) { throw new IllegalArgumentException("La cantidad es demasiado grande."); }
                carrito.set(i, d.conCantidad(suma)); return;
            }
        }
        carrito.add(new DetalleVenta(actual.codigo(), actual.nombreCompleto(), cantidad, actual.precio()));
    }
    public void quitarDelCarrito(DetalleVenta detalle) {
        if (detalle == null) throw new IllegalArgumentException("Selecciona una fila de la venta.");
        carrito.remove(detalle);
    }
    public void cancelarVenta() { carrito.clear(); }
    public BigDecimal total() {
        return new Venta(0,LocalDateTime.now(),carrito,BigDecimal.ZERO,"Efectivo",descuento,impuesto).total();
    }
    public BigDecimal calcularCambio(String recibido) {
        if (carrito.isEmpty()) throw new IllegalArgumentException("Agrega al menos un producto a la venta.");
        BigDecimal cambio = validarDinero(recibido, false).subtract(total());
        if (cambio.signum() < 0) throw new IllegalArgumentException("El efectivo no alcanza. Faltan " + TicketFormato.pesos(cambio.abs()) + ".");
        return cambio;
    }
    public Venta cobrar(String recibido) throws java.sql.SQLException {
        return cobrar(recibido, "Efectivo");
    }

    public Venta cobrar(String recibido, String pago) throws java.sql.SQLException {
        BigDecimal efectivo = BigDecimal.ZERO;
        if ("Efectivo".equals(pago)) {
            calcularCambio(recibido);
            efectivo = validarDinero(recibido, false);
        } else if ("Tarjeta".equals(pago)) {
            if (carrito.isEmpty()) throw new IllegalArgumentException("Agrega un producto a la venta.");
        } else {
            throw new IllegalArgumentException("Selecciona la forma de pago.");
        }
        Venta venta = bd.cobrar(carrito,efectivo,pago,descuento,impuesto);
        ventas.add(venta); carrito.clear();
        return venta;
    }
    public List<Venta> ventasDelDia(LocalDate dia) {
        return ventas.stream().filter(v -> v.fecha().toLocalDate().equals(dia)).toList();
    }
    public static String validarTexto(String texto, String campo) {
        String s = texto == null ? "" : texto.trim();
        if (s.isBlank()) throw new IllegalArgumentException(campo + " es obligatorio.");
        if (s.length() > 80 || s.contains("\t") || s.contains("\n") || s.contains("\r"))
            throw new IllegalArgumentException(campo + " debe tener hasta 80 caracteres y una sola línea.");
        return s;
    }
    public static String validarCodigo(String texto) {
        String codigo = validarTexto(texto, "Código").toUpperCase(Locale.ROOT);
        if (!codigo.matches("[A-Z0-9_-]{1,20}"))
            throw new IllegalArgumentException("El código debe tener de 1 a 20 letras sin acentos, números, guion o guion bajo.");
        return codigo;
    }
    public static BigDecimal validarDinero(String texto, boolean positivo) {
        String s = texto == null ? "" : texto.trim();
        if (!s.matches("[0-9]+([.,][0-9]{1,2})?"))
            throw new IllegalArgumentException("Escribe un importe válido con máximo dos decimales; por ejemplo, 25.00.");
        BigDecimal valor = new BigDecimal(s.replace(',', '.')).setScale(2, RoundingMode.UNNECESSARY);
        if (valor.signum() < 0 || (positivo && valor.signum() == 0))
            throw new IllegalArgumentException("El precio debe ser mayor que cero.");
        return valor;
    }
}
