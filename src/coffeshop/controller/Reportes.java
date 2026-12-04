package coffeshop.controller;

import java.awt.image.BufferedImage;
import java.io.*;
import java.nio.file.*;
import java.sql.*;
import java.time.LocalDate;
import java.util.*;
import javax.imageio.ImageIO;
import javafx.geometry.Insets;
import javafx.scene.control.*;
import javafx.scene.image.*;
import javafx.scene.layout.*;
import javafx.stage.FileChooser;
import net.sf.jasperreports.engine.*;

public class Reportes {
    private final Connection conexion;
    private final TabPane secciones;
    private final ComboBox<String> tipo = new ComboBox<>(), grupo = new ComboBox<>();
    private final DatePicker desde = new DatePicker(LocalDate.now().withDayOfMonth(1)), hasta = new DatePicker(LocalDate.now());
    private final ImageView hoja = new ImageView();
    private final Button anterior = new Button("Anterior"), siguiente = new Button("Siguiente"), exportar = new Button("Exportar PDF");
    private final Label paginas = new Label(), estado = new Label();
    private final List<String[]> catalogo = new ArrayList<>();
    private final List<Integer> ids = new ArrayList<>();
    private final Button analizar = new Button("Cierre de caja con IA");
    private final ComboBox<String> modelo = new ComboBox<>();
    private String resumen="";
    private JasperPrint reporte;
    private int pagina;

    public Reportes(Connection conexion, TabPane secciones) {
        this.conexion = conexion;
        this.secciones = secciones;
    }
    public void abrir() throws IOException {
        for (String linea : Files.readAllLines(Path.of("reportes/catalogo.tsv"))) {
            String[] datos = linea.split("\t");
            catalogo.add(datos);
            tipo.getItems().add(datos[1]);
        }
        modelo.getItems().addAll("llama-3.2-1b-instruct","gemma-3-1b-it-qat");
        modelo.setValue("llama-3.2-1b-instruct");
        Button generar = new Button("Generar vista previa");
        analizar.setOnAction(e -> analizarVentas());
        generar.setOnAction(e -> generar());
        anterior.setOnAction(e -> mostrar(pagina-1));
        siguiente.setOnAction(e -> mostrar(pagina+1));
        exportar.setOnAction(e -> guardar());
        tipo.setOnAction(e -> filtros());
        grupo.setOnAction(e -> limpiar());
        desde.valueProperty().addListener((o,a,b) -> limpiar());
        hasta.valueProperty().addListener((o,a,b) -> limpiar());
        hoja.setPreserveRatio(true);
        hoja.setFitWidth(680);
        ScrollPane vista = new ScrollPane(hoja);
        HBox fechas = new HBox(8,new Label("Desde"),desde,new Label("Hasta"),hasta,new Label("Grupo"),grupo);
        VBox panel = new VBox(8,new HBox(8,tipo,generar,exportar),fechas,new HBox(8,new Label("Modelo local"),modelo,analizar),new HBox(8,anterior,paginas,siguiente,estado),vista);
        VBox.setVgrow(vista,Priority.ALWAYS);
        panel.setPadding(new Insets(15));
        secciones.getTabs().add(new Tab("Reportes",panel));
        tipo.getSelectionModel().selectFirst();
        filtros();
    }
    private String modo() {
        return catalogo.get(tipo.getSelectionModel().getSelectedIndex())[2];
    }
    private void limpiar() {
        resumen=""; reporte=null; hoja.setImage(null); paginas.setText(""); estado.setText("");
        anterior.setDisable(true); siguiente.setDisable(true); exportar.setDisable(true);
    }
    private void filtros() {
        limpiar();
        String modo=modo();
        analizar.setDisable(!catalogo.get(tipo.getSelectionModel().getSelectedIndex())[0].equals("ingresos"));
        boolean clasificacion=modo.equals("categoria") || modo.equals("subcategoria");
        boolean fechas=!clasificacion && !modo.equals("inventario");
        desde.setDisable(!fechas); hasta.setDisable(!fechas || modo.equals("dia"));
        grupo.setDisable(!clasificacion);
        grupo.getItems().clear(); ids.clear();
        if (modo.equals("dia")) desde.setValue(LocalDate.now());
        if (modo.equals("mes")) {
            desde.setValue(LocalDate.now().minusMonths(11).withDayOfMonth(1));
            hasta.setValue(LocalDate.now());
        }
        if (!clasificacion) return;
        String sql="SELECT id,nombre FROM Categoria ORDER BY nombre";
        if (modo.equals("subcategoria")) sql="SELECT s.id,c.nombre,s.nombre FROM Subcategoria s JOIN Categoria c ON c.id=s.categoria ORDER BY c.nombre,s.nombre";
        try (Statement s=conexion.createStatement(); ResultSet r=s.executeQuery(sql)) {
            while(r.next()) {
                ids.add(r.getInt(1));
                String nombre=r.getString(2);
                if(modo.equals("subcategoria")) nombre+=" / "+r.getString(3);
                grupo.getItems().add(nombre);
            }
            grupo.getSelectionModel().selectFirst();
        } catch (SQLException ex) { estado.setText(ex.getMessage()); }
    }
    private void analizarVentas() {
        LocalDate inicio=desde.getValue(), fin=hasta.getValue();
        if(inicio==null || fin==null || fin.isBefore(inicio)) { estado.setText("Revisa las fechas."); return; }
        try {
            String elegido=modelo.getValue();
            String datos=coffeshop.service.AnalisisVentas.datos(conexion,inicio,fin);
            Dialog<ButtonType> ventana=new Dialog<>();
            ventana.initOwner(secciones.getScene().getWindow());
            ventana.setTitle("Cierre de caja · Talavera");
            TextArea cifras=new TextArea(datos); cifras.setEditable(false); cifras.setPrefRowCount(7);
            TextArea borrador=new TextArea(); borrador.setWrapText(true); borrador.setPrefRowCount(5);
            Label aviso=new Label("Generando con LM Studio…");
            ventana.getDialogPane().setContent(new VBox(8,new Label("Cifras del periodo"),cifras,new Label("Nota del cierre"),aviso,borrador));
            ventana.getDialogPane().getButtonTypes().addAll(ButtonType.OK,ButtonType.CANCEL);
            ventana.getDialogPane().lookupButton(ButtonType.OK).setDisable(true);
            javafx.concurrent.Task<String> tarea=new javafx.concurrent.Task<>() {
                protected String call() throws Exception { return coffeshop.service.AnalisisVentas.resumir(datos,elegido); }
            };
            tarea.setOnSucceeded(e->{borrador.setText(tarea.getValue()); aviso.setText("Revisa el resumen antes de incluirlo en el PDF."); ventana.getDialogPane().lookupButton(ButtonType.OK).setDisable(false);});
            tarea.setOnFailed(e->aviso.setText("Revisa que LM Studio esté activo en el puerto 1234 y que el modelo esté disponible."));
            Thread hilo=new Thread(tarea); hilo.setDaemon(true); hilo.start();
            if(ventana.showAndWait().orElse(ButtonType.CANCEL)==ButtonType.OK) {
                resumen=borrador.getText().strip(); generar();
            } else tarea.cancel(true);
        } catch(Exception ex) {estado.setText(ex.getMessage());}
    }

    private void generar() {
        String comentario=resumen;
        limpiar();
        resumen=comentario;
        try {
            Map<String,Object> parametros=new HashMap<>();
            String filtro="Productos activos";
            if (!desde.isDisabled()) {
                LocalDate inicio=desde.getValue();
                LocalDate fin=modo().equals("dia")?inicio:hasta.getValue();
                if(inicio==null || fin==null || fin.isBefore(inicio)) throw new IllegalArgumentException("Revisa las fechas.");
                parametros.put("DESDE",Timestamp.valueOf(inicio.atStartOfDay()));
                parametros.put("HASTA",Timestamp.valueOf(fin.plusDays(1).atStartOfDay()));
                filtro="Desde "+inicio+" hasta "+fin;
            }
            if (!grupo.isDisabled()) {
                int indice=grupo.getSelectionModel().getSelectedIndex();
                if(indice<0) throw new IllegalArgumentException("Selecciona un grupo.");
                parametros.put("GRUPO",ids.get(indice)); filtro=grupo.getValue();
            }
            parametros.put("RESUMEN",resumen);
            parametros.put("FILTRO",filtro);
            parametros.put("LOGO",Path.of("reportes","logo.png").toAbsolutePath().toString());
            String nombre=catalogo.get(tipo.getSelectionModel().getSelectedIndex())[0];
            JasperReport plantilla=JasperCompileManager.compileReport("reportes/"+nombre+".jrxml");
            reporte=JasperFillManager.fillReport(plantilla,parametros,conexion);
            mostrar(0);
        } catch(Exception ex) { limpiar(); estado.setText("No se pudo generar: "+ex.getMessage()); }
    }
    private void mostrar(int numero) {
        try {
            int total=reporte.getPages().size();
            if(numero<0 || numero>=total) return;
            java.awt.Image imagen=JasperPrintManager.printPageToImage(reporte,numero,1.4f);
            BufferedImage copia=new BufferedImage(imagen.getWidth(null),imagen.getHeight(null),BufferedImage.TYPE_INT_RGB);
            java.awt.Graphics g=copia.getGraphics();
            g.drawImage(imagen,0,0,null); g.dispose();
            ByteArrayOutputStream bytes=new ByteArrayOutputStream();
            ImageIO.write(copia,"png",bytes);
            hoja.setImage(new Image(new ByteArrayInputStream(bytes.toByteArray())));
            pagina=numero;
            paginas.setText("Página "+(pagina+1)+" de "+total);
            anterior.setDisable(pagina==0); siguiente.setDisable(pagina==total-1); exportar.setDisable(false);
        } catch(Exception ex) { estado.setText(ex.getMessage()); }
    }
    private void guardar() {
        FileChooser selector=new FileChooser();
        selector.getExtensionFilters().add(new FileChooser.ExtensionFilter("Archivo PDF","*.pdf"));
        selector.setInitialFileName(catalogo.get(tipo.getSelectionModel().getSelectedIndex())[0]+".pdf");
        File destino=selector.showSaveDialog(secciones.getScene().getWindow());
        if(destino==null) return;
        try {
            JasperExportManager.exportReportToPdfFile(reporte,destino.getAbsolutePath());
            estado.setText("PDF guardado.");
        } catch(JRException ex) { estado.setText(ex.getMessage()); }
    }
}
