package coffeshop.model;

import java.math.BigDecimal;

public record DetalleVenta(String codigo, String nombre, int cantidad, BigDecimal precio) {
    public BigDecimal subtotal() { return precio.multiply(BigDecimal.valueOf(cantidad)); }
    public DetalleVenta conCantidad(int nuevaCantidad) {
        return new DetalleVenta(codigo, nombre, nuevaCantidad, precio);
    }
}
