package coffeshop.controller;

import coffeshop.model.*;
import coffeshop.service.*;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import javafx.beans.property.SimpleStringProperty;
import javafx.collections.FXCollections;
import javafx.fxml.FXML;
import javafx.scene.control.*;

public class MainController {
    private final CajaService caja;
    @FXML private ComboBox<Producto> productoCombo;
    @FXML private ComboBox<String> presentacionCombo, pagoCombo;
    @FXML private TextField buscarField;
    @FXML private ListView<Producto> resultadosLista;
    @FXML private TextField cantidadField, efectivoField, codigoField, nombreField, precioField;
    @FXML private Label precioLabel, totalLabel, cambioLabel, estadoLabel, resumenDiaLabel, fechaDiaLabel;
    @FXML private TableView<DetalleVenta> carritoTabla;
    @FXML private TableColumn<DetalleVenta,String> carritoProducto, carritoCantidad, carritoPrecio, carritoSubtotal;
    @FXML private TableView<Producto> productosTabla;
    @FXML private TableColumn<Producto,String> productoCodigo, productoNombre, productoPrecio;
    @FXML private TableView<Venta> ventasTabla;
    @FXML private TableColumn<Venta,String> ventaFolio, ventaHora, ventaTotal, ventaEfectivo, ventaCambio, ventaPago;
    @FXML private TextArea ticketArea, ticketDiaArea;
    @FXML private Button modificarButton, guardarProductoButton;
    @FXML private TabPane secciones;
    @FXML private ComboBox<Integer> descuentoCombo, impuestoCombo;
    private LocalDate diaMostrado;

    public MainController(CajaService caja) { this.caja = caja; }
    @FXML private void initialize() throws Exception {
        carritoProducto.setCellValueFactory(c -> texto(c.getValue().nombre()));
        carritoCantidad.setCellValueFactory(c -> texto(Integer.toString(c.getValue().cantidad())));
        carritoPrecio.setCellValueFactory(c -> texto(TicketFormato.pesos(c.getValue().precio())));
        carritoSubtotal.setCellValueFactory(c -> texto(TicketFormato.pesos(c.getValue().subtotal())));
        productoCodigo.setCellValueFactory(c -> texto(c.getValue().codigo()));
        productoNombre.setCellValueFactory(c -> texto(c.getValue().nombreCompleto()));
        productoPrecio.setCellValueFactory(c -> texto(TicketFormato.pesos(c.getValue().precio())));
        ventaFolio.setCellValueFactory(c -> texto(String.format("%04d", c.getValue().folio())));
        ventaHora.setCellValueFactory(c -> texto(c.getValue().fecha().format(DateTimeFormatter.ofPattern("HH:mm:ss"))));
        ventaTotal.setCellValueFactory(c -> texto(TicketFormato.pesos(c.getValue().total())));
        ventaPago.setCellValueFactory(c -> texto(c.getValue().pago()));
        ventaEfectivo.setCellValueFactory(c -> texto(TicketFormato.pesos(c.getValue().efectivo())));
        ventaCambio.setCellValueFactory(c -> texto(TicketFormato.pesos(c.getValue().cambio())));
        carritoTabla.setPlaceholder(new Label("Agrega productos para iniciar una venta."));
        ventasTabla.setPlaceholder(new Label("Todavía no hay ventas de hoy."));
        productosTabla.setPlaceholder(new Label("No hay productos."));
        productoCombo.valueProperty().addListener((obs, anterior, nuevo) -> cargarPresentaciones());
        presentacionCombo.valueProperty().addListener((obs, anterior, nuevo) -> actualizarPrecio());
        resultadosLista.setItems(productoCombo.getItems());
        buscarField.textProperty().addListener((obs, anterior, nuevo) -> filtrarProductos());
        pagoCombo.getItems().addAll("Efectivo", "Tarjeta");
        pagoCombo.setValue("Efectivo");
        pagoCombo.valueProperty().addListener((obs, anterior, nuevo) -> {
            efectivoField.clear();
            efectivoField.setDisable("Tarjeta".equals(nuevo));
            actualizarCambio();
        });
        efectivoField.textProperty().addListener((obs, anterior, nuevo) -> actualizarCambio());
        productosTabla.getSelectionModel().selectedItemProperty().addListener((obs, anterior, p) -> {
            if (p == null) return;
            codigoField.setText(p.codigo()); nombreField.setText(p.nombre()); precioField.setText(p.precio().toPlainString());
            codigoField.setDisable(true); modificarButton.setDisable(false); guardarProductoButton.setDisable(true);
        });
        ventasTabla.getSelectionModel().selectedItemProperty().addListener((obs, anterior, venta) -> {
            if (venta != null) ticketDiaArea.setText(TicketFormato.crear(venta));
        });
        secciones.getSelectionModel().selectedItemProperty().addListener((obs, anterior, tab) -> actualizarVentas());
        descuentoCombo.getItems().addAll(0,5,10,15,20);
        impuestoCombo.getItems().addAll(0,16);
        descuentoCombo.setValue(0); impuestoCombo.setValue(0);
        descuentoCombo.setOnAction(e -> { caja.descuento=descuentoCombo.getValue(); actualizarCarrito(); });
        impuestoCombo.setOnAction(e -> { caja.impuesto=impuestoCombo.getValue(); actualizarCarrito(); });
        refrescarProductos(); actualizarCarrito(); actualizarVentas(); nuevoProducto();
        new Administracion(caja.bd,secciones,()->ejecutar(()->{ caja.recargar(); refrescarProductos(); })).abrir();
        new Reportes(caja.bd.getConexion(),secciones).abrir();
        estado("Listo. Selecciona un producto para comenzar.", false);
    }
    private SimpleStringProperty texto(String s) { return new SimpleStringProperty(s); }
    private void estado(String mensaje, boolean error) {
        estadoLabel.setText(mensaje);
        estadoLabel.getStyleClass().removeAll("error", "correcto");
        estadoLabel.getStyleClass().add(error ? "error" : "correcto");
    }
    private void ejecutar(Accion accion) {
        try { accion.hacer(); }
        catch (IllegalArgumentException ex) { estado(ex.getMessage(), true); }
        catch (java.sql.SQLException ex) { estado(ex.getMessage(), true); }
    }
    @FunctionalInterface private interface Accion { void hacer() throws java.sql.SQLException; }
    private void refrescarProductos() {
        productosTabla.setItems(FXCollections.observableArrayList(caja.productos()));
        filtrarProductos();
    }

    private String paraBuscar(String nombre) {
        return nombre.toLowerCase(java.util.Locale.ROOT).trim()
            .replace('á', 'a').replace('é', 'e').replace('í', 'i').replace('ó', 'o').replace('ú', 'u');
    }

    private void filtrarProductos() {
        String busqueda = paraBuscar(buscarField.getText());
        Producto anterior = productoCombo.getValue();
        productoCombo.setValue(null);
        productoCombo.getItems().clear();
        java.util.List<String> bebidas = new java.util.ArrayList<>();
        for (Producto p : caja.productos()) {
            if (!paraBuscar(p.nombre()).contains(busqueda)) continue;
            if (p.presentacion().isEmpty() || !bebidas.contains(p.nombre())) {
                productoCombo.getItems().add(p);
                if (!p.presentacion().isEmpty()) bebidas.add(p.nombre());
                if (anterior != null && p.codigo().equals(anterior.codigo())) {
                    productoCombo.setValue(p);
                }
            }
        }
        if (productoCombo.getItems().size() == 1) productoCombo.getSelectionModel().selectFirst();
        if (productoCombo.getItems().isEmpty()) productoCombo.setPromptText("Sin coincidencias");
        else productoCombo.setPromptText("Elige un producto");
        mostrarResultados(!busqueda.isEmpty() && !productoCombo.getItems().isEmpty());
        cargarPresentaciones();
    }

    private void mostrarResultados(boolean mostrar) {
        int filas = Math.min(5, resultadosLista.getItems().size());
        resultadosLista.setPrefHeight(filas * 25 + 2);
        resultadosLista.setVisible(mostrar);
        resultadosLista.setManaged(mostrar);
        productoCombo.setVisible(!mostrar);
        productoCombo.setManaged(!mostrar);
    }

    @FXML private void elegirResultado() {
        Producto elegido = resultadosLista.getSelectionModel().getSelectedItem();
        if (elegido == null) return;
        buscarField.setText(elegido.nombre());
        productoCombo.setValue(elegido);
        mostrarResultados(false);
    }

    private void cargarPresentaciones() {
        Producto seleccionado = productoCombo.getValue();
        presentacionCombo.getItems().clear();
        if (seleccionado != null && !seleccionado.presentacion().isEmpty()) {
            for (Producto p : caja.productos()) {
                if (p.nombre().equals(seleccionado.nombre()) && !p.presentacion().isEmpty()) {
                    presentacionCombo.getItems().add(p.presentacion());
                }
            }
            presentacionCombo.getSelectionModel().selectFirst();
        }
        presentacionCombo.setDisable(presentacionCombo.getItems().size() < 2);
        actualizarPrecio();
    }

    private Producto productoElegido() {
        Producto seleccionado = productoCombo.getValue();
        if (seleccionado == null || seleccionado.presentacion().isEmpty()) return seleccionado;
        for (Producto p : caja.productos()) {
            if (p.nombre().equals(seleccionado.nombre()) && p.presentacion().equals(presentacionCombo.getValue())) {
                return p;
            }
        }
        return null;
    }

    private void actualizarPrecio() {
        Producto p = productoElegido();
        if (p == null) precioLabel.setText("-");
        else precioLabel.setText(TicketFormato.pesos(p.precio()));
    }
    private void actualizarCarrito() {
        carritoTabla.setItems(FXCollections.observableArrayList(caja.carrito()));
        totalLabel.setText(TicketFormato.pesos(caja.total())); actualizarCambio();
    }
    private void actualizarCambio() {
        if ("Tarjeta".equals(pagoCombo.getValue())) {
            cambioLabel.setText("-");
            if (!caja.carrito().isEmpty()) estado("Pago con tarjeta por " + TicketFormato.pesos(caja.total()), false);
            return;
        }
        try {
            cambioLabel.setText(TicketFormato.pesos(caja.calcularCambio(efectivoField.getText())));
            estado("El efectivo es suficiente. Puedes finalizar la venta.", false);
        } catch (IllegalArgumentException ex) {
            cambioLabel.setText("—");
            if (!caja.carrito().isEmpty()) {
                boolean vacio = efectivoField.getText().isBlank();
                estado(vacio ? "Captura el efectivo recibido." : ex.getMessage(), !vacio);
            }
        }
    }
    private void actualizarVentas() {
        LocalDate hoy = LocalDate.now();
        if (!hoy.equals(diaMostrado)) { ticketDiaArea.clear(); diaMostrado = hoy; }
        var delDia = caja.ventasDelDia(hoy);
        Venta seleccionada = ventasTabla.getSelectionModel().getSelectedItem();
        ventasTabla.setItems(FXCollections.observableArrayList(delDia));
        if (seleccionada != null && delDia.contains(seleccionada)) {
            ventasTabla.getSelectionModel().select(seleccionada);
        } else {
            ventasTabla.getSelectionModel().clearSelection(); ticketDiaArea.clear();
        }
        BigDecimal total = delDia.stream().map(Venta::total).reduce(new BigDecimal("0.00"), BigDecimal::add);
        fechaDiaLabel.setText(hoy.format(DateTimeFormatter.ofPattern("dd/MM/yyyy")));
        resumenDiaLabel.setText(delDia.size() + " venta(s)  ·  Total vendido: " + TicketFormato.pesos(total));
    }
    @FXML private void agregarAlTicket() { ejecutar(() -> {
        caja.agregarAlCarrito(productoElegido(), cantidadField.getText());
        actualizarCarrito(); cantidadField.setText("1"); estado("Producto agregado a la venta.", false);
    }); }
    @FXML private void quitarDelTicket() { ejecutar(() -> {
        caja.quitarDelCarrito(carritoTabla.getSelectionModel().getSelectedItem());
        actualizarCarrito(); estado("Artículo quitado de la venta actual.", false);
    }); }
    @FXML private void cancelarVenta() {
        caja.cancelarVenta(); efectivoField.clear(); actualizarCarrito(); estado("Venta actual cancelada.", false);
    }
    @FXML private void finalizarVenta() { ejecutar(() -> {
        Venta venta = caja.cobrar(efectivoField.getText(), pagoCombo.getValue());
        ticketArea.setText(TicketFormato.crear(venta));
        descuentoCombo.setValue(0); impuestoCombo.setValue(0);
        efectivoField.clear(); actualizarCarrito(); actualizarVentas();
        pagoCombo.setValue("Efectivo");
        if (venta.pago().equals("Tarjeta")) estado("Venta con tarjeta registrada.", false);
        else estado("Venta " + String.format("%04d", venta.folio()) + " guardada. Entrega " + TicketFormato.pesos(venta.cambio()) + " de cambio.", false);
    }); }
    @FXML private void nuevoProducto() {
        productosTabla.getSelectionModel().clearSelection();
        codigoField.clear(); nombreField.clear(); precioField.clear(); codigoField.setDisable(false);
        modificarButton.setDisable(true); guardarProductoButton.setDisable(false);
    }
    @FXML private void guardarProducto() { ejecutar(() -> {
        caja.agregarProducto(codigoField.getText(), nombreField.getText(), precioField.getText());
        refrescarProductos(); nuevoProducto(); estado("Producto agregado y guardado.", false);
    }); }
    @FXML private void modificarProducto() { ejecutar(() -> {
        caja.modificarProducto(codigoField.getText(), nombreField.getText(), precioField.getText());
        refrescarProductos(); nuevoProducto(); estado("Producto modificado y guardado.", false);
    }); }
    @FXML private void refrescarVentas() { actualizarVentas(); estado("Ventas del día actualizadas.", false); }
}
