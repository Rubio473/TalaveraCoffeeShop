package coffeshop.service;

import coffeshop.model.*;
import java.math.BigDecimal;
import java.time.format.DateTimeFormatter;

public final class TicketFormato {
    private TicketFormato() { }
    public static String pesos(BigDecimal valor) { return "$" + valor.setScale(2).toPlainString(); }
    public static String crear(Venta venta) {
        StringBuilder t = new StringBuilder("        TALAVERA COFFEE SHOP\n       TICKET DE VENTA\n\n");
        t.append("Folio: ").append(String.format("%04d", venta.folio())).append('\n');
        t.append("Fecha: ").append(venta.fecha().format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm"))).append("\n\n");
        for (DetalleVenta d : venta.detalles()) {
            t.append(d.cantidad()).append(" x ").append(d.nombre()).append('\n');
            t.append("  ").append(pesos(d.precio())).append(" c/u  =  ").append(pesos(d.subtotal())).append('\n');
        }
        BigDecimal subtotal = BigDecimal.ZERO, base = BigDecimal.ZERO;
        for (DetalleVenta d : venta.detalles()) {
            subtotal = subtotal.add(d.subtotal());
            base = base.add(Venta.unitario(d.precio(),venta.descuento(),0).multiply(BigDecimal.valueOf(d.cantidad())));
        }
        t.append("\nSubtotal: ").append(pesos(subtotal));
        t.append("\nDescuento ").append(venta.descuento()).append("%: ").append(pesos(subtotal.subtract(base)));
        t.append("\nImpuesto ").append(venta.impuesto()).append("%: ").append(pesos(venta.total().subtract(base)));
        t.append("\nTOTAL:     ").append(pesos(venta.total())).append('\n');
        t.append("Pago: ").append(venta.pago()).append('\n');
        if (venta.pago().equals("Efectivo")) {
            t.append("EFECTIVO:  ").append(pesos(venta.efectivo())).append('\n');
            t.append("CAMBIO:    ").append(pesos(venta.cambio())).append('\n');
        }
        t.append("\nGracias por tu compra. :)");
        return t.toString();
    }
}
