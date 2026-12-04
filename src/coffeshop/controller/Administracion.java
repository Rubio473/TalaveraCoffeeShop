package coffeshop.controller;

import coffeshop.service.BaseDatos;
import javafx.scene.control.*;
import javafx.scene.layout.*;
import javafx.scene.image.*;
import javafx.stage.FileChooser;
import java.io.File;
import java.nio.file.*;
import java.util.*;

public class Administracion {
    private final BaseDatos bd;
    private final coffeshop.datos.BaseDatos tablas;
    private final Runnable recargar;
    private final TabPane tabs;
    private final Label mensaje = new Label();
    private final ListView<String> inventario = new ListView<>();
    private List<String[]> filas = new ArrayList<>();
    private final TextField buscar = new TextField();
    private final CheckBox bajos = new CheckBox("Solo bajo mínimo");
    private final TextField cantidad = new TextField("1");
    private final TextField minimo = new TextField();
    private final ComboBox<String> tipo = new ComboBox<>();
    private final ComboBox<String> categoria = new ComboBox<>(), sub = new ComboBox<>();
    private final TextField nombre = new TextField();
    private final ImageView imagen = new ImageView();
    private final TextField folio = new TextField(), piezas = new TextField("1");
    private final ListView<String> detalles = new ListView<>();
    private final TextArea recibo = new TextArea();
    private List<String[]> venta = new ArrayList<>();
    private long consultado;

    public Administracion(BaseDatos bd, TabPane tabs, Runnable recargar) {
        this.bd=bd; tablas=new coffeshop.datos.BaseDatos(bd.getConexion()); this.tabs=tabs; this.recargar=recargar;
    }
    private interface Accion { void ejecutar() throws Exception; }
    private void intentar(Accion accion) {
        try { accion.ejecutar(); } catch (Exception e) {
            Alert alerta=new Alert(Alert.AlertType.WARNING);
            alerta.setHeaderText("Revisa la operación");
            alerta.setContentText(e.getMessage());
            alerta.showAndWait();
        }
    }
    private Button boton(String texto, Accion accion) {
        Button b=new Button(texto);
        b.setOnAction(e -> intentar(accion));
        return b;
    }
    private String[] seleccionado() {
        int i=inventario.getSelectionModel().getSelectedIndex();
        if(i<0) throw new IllegalArgumentException("Selecciona un producto.");
        return filas.get(i);
    }
    private int id(ComboBox<String> lista) {
        if(lista.getValue()==null) throw new IllegalArgumentException("Selecciona una categoría y subcategoría.");
        return Integer.parseInt(lista.getValue().split(" · ")[0]);
    }
    private void categorias() throws Exception {
        categoria.getItems().clear();
        for(String[] r:tablas.consultar("Categoria","id,nombre",null)) categoria.getItems().add(r[0]+" · "+r[1]);
        categoria.getSelectionModel().selectFirst();
        subs();
    }
    private void subs() throws Exception {
        sub.getItems().clear();
        if(categoria.getValue()==null) return;
        for(String[] r:tablas.consultar("Subcategoria","id,nombre","categoria=?",id(categoria))) sub.getItems().add(r[0]+" · "+r[1]);
        sub.getSelectionModel().selectFirst();
    }
    private void mostrar() throws Exception {
        String sql="SELECT p.codigo,p.nombre,p.presentacion,p.existencia,p.minimo,p.imagen,c.nombre,s.nombre,p.activo FROM Producto p LEFT JOIN Subcategoria s ON s.id=p.subcategoria LEFT JOIN Categoria c ON c.id=s.categoria WHERE LOWER(p.nombre) LIKE ?";
        if(bajos.isSelected()) sql+=" AND p.existencia<=p.minimo AND p.activo=1";
        filas=bd.consultar(sql+" ORDER BY p.nombre,p.codigo","%"+buscar.getText().trim().toLowerCase()+"%");
        inventario.getItems().clear();
        imagen.setImage(null);
        for(String[] r:filas) {
            String estado="Disponible";
            if(r[8].equals("0")) estado="Inactivo";
            else if(Integer.parseInt(r[3])<=Integer.parseInt(r[4])) estado="BAJO";
            inventario.getItems().add(r[0]+" · "+r[1]+" "+r[2]+"  |  "+r[3]+" unidades  |  mínimo "+r[4]+"  |  "+estado);
        }
    }
    private void verProducto() {
        if(inventario.getSelectionModel().getSelectedIndex()<0) return;
        String[] r=seleccionado();
        minimo.setText(r[4]);
        for(String item : categoria.getItems()) {
            if(item.endsWith(" · "+r[6])) { categoria.setValue(item); break; }
        }
        for(String item : sub.getItems()) {
            if(item.endsWith(" · "+r[7])) { sub.setValue(item); break; }
        }
        mensaje.setText(r[6]==null ? "Sin clasificación" : r[6]+" / "+r[7]);
        imagen.setImage(null);
        if(r[5]!=null && Files.isRegularFile(Path.of(r[5]))) imagen.setImage(new Image(Path.of(r[5]).toUri().toString()));
    }
    private void guardarFicha() throws Exception {
        int m=Integer.parseInt(minimo.getText());
        if(m<0) throw new IllegalArgumentException("El mínimo debe ser cero o mayor.");
        bd.cambiar("UPDATE Producto SET minimo=?,subcategoria=? WHERE codigo=?",m,id(sub),seleccionado()[0]);
        mostrar(); mensaje.setText("Ficha guardada.");
    }
    private void cambiarImagen() throws Exception {
        String codigo=seleccionado()[0];
        FileChooser selector=new FileChooser();
        selector.getExtensionFilters().add(new FileChooser.ExtensionFilter("Imagen","*.png","*.jpg","*.jpeg"));
        File f=selector.showOpenDialog(tabs.getScene().getWindow());
        if(f==null) return;
        Image foto=new Image(f.toURI().toString());
        if(foto.isError()) throw new IllegalArgumentException("Imagen inválida.");
        Path destino=Files.createTempFile(Path.of("imagenes"),codigo+"-", ".img");
        Files.copy(f.toPath(),destino,StandardCopyOption.REPLACE_EXISTING);
        bd.cambiar("UPDATE Producto SET imagen=? WHERE codigo=?",destino.toString(),codigo);
        mostrar(); mensaje.setText("Imagen guardada.");
    }
    private void clasificar(boolean grupo, boolean nuevo) throws Exception {
        String texto=nombre.getText().trim();
        if(texto.isEmpty() || texto.length()>80) throw new IllegalArgumentException("Escribe un nombre de hasta 80 caracteres.");
        String tabla=grupo?"Categoria":"Subcategoria";
        if(nuevo) {
            int siguiente=Integer.parseInt(bd.consultar("SELECT COALESCE(MAX(id),0)+1 FROM "+tabla).get(0)[0]);
            if(grupo) bd.cambiar("INSERT INTO Categoria(id,nombre) VALUES(?,?)",siguiente,texto);
            else bd.cambiar("INSERT INTO Subcategoria(id,categoria,nombre) VALUES(?,?,?)",siguiente,id(categoria),texto);
        } else bd.cambiar("UPDATE "+tabla+" SET nombre=? WHERE id=?",texto,id(grupo?categoria:sub));
        categorias(); mostrar(); nombre.clear();
    }
    private void consultarVenta() throws Exception {
        consultado=0; detalles.getItems().clear();
        long f=Long.parseLong(folio.getText().trim());
        venta=bd.consultar("SELECT codigo,nombreVendido,cantidad,devuelto FROM DetalleVenta WHERE folio=? ORDER BY renglon",f);
        if(venta.isEmpty()) throw new IllegalArgumentException("No se encontró la venta.");
        for(String[] r:venta) detalles.getItems().add(r[1]+" | vendidos "+r[2]+" | devueltos "+r[3]);
        consultado=f;
    }
    private void devolver(boolean todo) throws Exception {
        if(consultado==0 || !folio.getText().trim().equals(Long.toString(consultado))) throw new IllegalArgumentException("Consulta la venta primero.");
        int i=detalles.getSelectionModel().getSelectedIndex();
        if(!todo && i<0) throw new IllegalArgumentException("Selecciona el producto.");
        String comprobante=bd.devolver(consultado,todo?"":venta.get(i)[0],todo?0:Integer.parseInt(piezas.getText()),todo);
        recibo.setText(comprobante); consultarVenta(); mostrar();
    }
    public void abrir() throws Exception {
        tipo.getItems().addAll("Entrada","Salida","Ajuste"); tipo.setValue("Entrada");
        cantidad.setPrefWidth(72); minimo.setPrefWidth(65); buscar.setPromptText("Buscar producto");
        nombre.setPromptText("Nombre de categoría o subcategoría");
        imagen.setFitWidth(230); imagen.setPreserveRatio(true);
        VBox panel=new VBox(8,new HBox(10,buscar,bajos,boton("Actualizar",this::mostrar)),inventario,
            new HBox(8,tipo,cantidad,boton("Registrar movimiento",()->{bd.movimiento(seleccionado()[0],Integer.parseInt(cantidad.getText()),tipo.getValue());mostrar();mensaje.setText("Movimiento registrado.");})),
            new HBox(8,categoria,sub,new Label("Mínimo"),minimo,boton("Guardar ficha",this::guardarFicha)),
            new HBox(8,nombre,boton("Nueva categoría",()->clasificar(true,true)),boton("Nueva subcategoría",()->clasificar(false,true)),boton("Renombrar categoría",()->clasificar(true,false)),boton("Renombrar subcategoría",()->clasificar(false,false))),
            new HBox(8,imagen,boton("Cambiar imagen",this::cambiarImagen),boton("Activar / baja lógica",()->{String[] r=seleccionado();bd.cambiar("UPDATE Producto SET activo=? WHERE codigo=?",r[8].equals("0")?1:0,r[0]);recargar.run();mostrar();})),mensaje);
        panel.getStyleClass().add("contenido"); VBox.setVgrow(inventario,Priority.ALWAYS);
        Tab inv=new Tab("Inventario y catálogo",panel);
        categoria.setOnAction(e->intentar(this::subs)); bajos.setOnAction(e->intentar(this::mostrar));
        buscar.textProperty().addListener((o,a,b)->intentar(this::mostrar));
        inventario.getSelectionModel().selectedIndexProperty().addListener((o,a,b)->verProducto());
        folio.setPromptText("Folio de venta"); piezas.setPrefWidth(65); recibo.setEditable(false);
        VBox devoluciones=new VBox(10,new HBox(8,folio,boton("Consultar venta",this::consultarVenta)),detalles,
            new HBox(8,new Label("Cantidad"),piezas,boton("Devolver producto",()->devolver(false)),boton("Devolver todo lo pendiente",()->devolver(true))),recibo);
        devoluciones.getStyleClass().add("contenido");
        tabs.getTabs().addAll(inv,new Tab("Devoluciones",devoluciones));
        inv.setOnSelectionChanged(e->{if(inv.isSelected()) intentar(this::mostrar);});
        categorias(); mostrar();
    }
}
