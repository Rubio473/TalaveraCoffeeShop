package coffeshop.model;

import java.math.BigDecimal;

public record Producto(String codigo, String nombre, BigDecimal precio, String presentacion) {
    public Producto(String codigo, String nombre, BigDecimal precio) {
        this(codigo, nombre, precio, "");
    }

    public String nombreCompleto() {
        if (presentacion.isEmpty()) return nombre;
        return nombre + " - " + presentacion;
    }

    @Override
    public String toString() {
        return nombre;
    }
}
