package coffeshop;

import coffeshop.controller.MainController;
import coffeshop.service.*;
import java.nio.file.Path;
import javafx.application.Application;
import javafx.fxml.FXMLLoader;
import javafx.scene.Scene;
import javafx.scene.control.Alert;
import javafx.stage.Stage;

public class Main extends Application {
    @Override public void start(Stage stage) {
        try {
            String servidor = System.getenv().getOrDefault("TALAVERA_SERVIDOR","local");
            BaseDatos bd = new BaseDatos(servidor,System.getenv().getOrDefault("TALAVERA_USUARIO","SA"),System.getenv().getOrDefault("TALAVERA_CLAVE",""));
            stage.setOnHidden(e -> bd.cerrarConexion());
            CajaService caja = new CajaService(bd);
            FXMLLoader loader = new FXMLLoader(Main.class.getResource("/coffeshop/view/Main.fxml"));
            loader.setControllerFactory(tipo -> new MainController(caja));
            Scene scene = new Scene(loader.load(), 1080, 720);
            scene.getStylesheets().add(Main.class.getResource("/coffeshop/view/estilo.css").toExternalForm());
            stage.setTitle("Talavera Coffee Shop · Caja de ventas");
            stage.setScene(scene); stage.setMinWidth(980); stage.setMinHeight(680); stage.show();
        } catch (Exception ex) {
            Alert alerta = new Alert(Alert.AlertType.ERROR);
            alerta.setTitle("No se pudo abrir Talavera Coffee Shop");
            alerta.setHeaderText("Revisa los archivos y los permisos de la carpeta datos.");
            alerta.setContentText(ex.getMessage()); alerta.showAndWait();
            javafx.application.Platform.exit();
        }
    }
    public static void main(String[] args) { launch(args); }
}
