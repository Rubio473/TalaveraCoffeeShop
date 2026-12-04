package coffeshop.model;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDateTime;
import java.util.List;

public record Venta(long folio, LocalDateTime fecha, List<DetalleVenta> detalles, BigDecimal efectivo, String pago, int descuento, int impuesto) {
    public Venta { detalles = List.copyOf(detalles); }
    public static BigDecimal unitario(BigDecimal precio, int descuento, int impuesto) {
        BigDecimal base = precio.multiply(BigDecimal.valueOf(100-descuento)).movePointLeft(2).setScale(2,RoundingMode.HALF_UP);
        return base.multiply(BigDecimal.valueOf(100+impuesto)).movePointLeft(2).setScale(2,RoundingMode.HALF_UP);
    }
    public BigDecimal total() {
        BigDecimal suma = BigDecimal.ZERO.setScale(2);
        for (DetalleVenta d : detalles) suma = suma.add(unitario(d.precio(),descuento,impuesto).multiply(BigDecimal.valueOf(d.cantidad())));
        return suma;
    }
    public BigDecimal cambio() {
        if (pago.equals("Tarjeta")) return BigDecimal.ZERO;
        return efectivo.subtract(total());
    }
}
