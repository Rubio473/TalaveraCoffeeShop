package coffeshop.service;

import com.google.gson.*;
import java.net.*;
import java.net.http.*;
import java.nio.file.*;
import java.sql.*;
import java.time.*;
import java.util.List;
import javax.xml.parsers.DocumentBuilderFactory;

public class AnalisisVentas {
    public static String datos(Connection conexion, LocalDate inicio, LocalDate fin) throws Exception {
        StringBuilder texto = new StringBuilder("Periodo: " + inicio + " a " + fin + "\n");
        for (String nombre : List.of("ingresos", "vendidos")) {
            var documento = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(Path.of("reportes",nombre+".jrxml").toFile());
            String sql = documento.getElementsByTagName("queryString").item(0).getTextContent()
                .replace("$P{DESDE}", "?").replace("$P{HASTA}", "?");
            try (PreparedStatement s = conexion.prepareStatement(sql)) {
                s.setTimestamp(1,Timestamp.valueOf(inicio.atStartOfDay()));
                s.setTimestamp(2,Timestamp.valueOf(fin.plusDays(1).atStartOfDay()));
                if (nombre.equals("vendidos")) s.setMaxRows(5);
                try (ResultSet r = s.executeQuery()) {
                    while (r.next()) {
                        if (nombre.equals("ingresos")) texto.append("Ventas: $").append(r.getBigDecimal(1))
                            .append("; devoluciones: $").append(r.getBigDecimal(2)).append("; ingreso neto: $").append(r.getBigDecimal(3)).append("\n");
                        else texto.append(r.getString(1)).append(": ").append(r.getInt(2)).append(" unidades vendidas\n");
                    }
                }
            }
        }
        return texto.toString();
    }

    public static String resumir(String datos, String modelo) throws Exception {
        JsonObject mensaje = new JsonObject();
        mensaje.addProperty("role","user");
        String[] filas = datos.split("\\n");
        if (filas.length < 3) return "No hubo productos vendidos en el periodo. " + filas[1];
        String lider = filas[2];
        mensaje.addProperty("content","Convierte esta línea en una oración breve en español para una nota interna de caja. Conserva el nombre y la cantidad. Empieza por El producto con más ventas fue. Sin saludos. Dato: " + lider);
        JsonArray mensajes = new JsonArray();
        mensajes.add(mensaje);
        JsonObject solicitud = new JsonObject();
        solicitud.addProperty("model",modelo);
        solicitud.addProperty("temperature",0.1);
        solicitud.addProperty("max_tokens",180);
        solicitud.add("messages",mensajes);
        HttpRequest peticion = HttpRequest.newBuilder(URI.create("http://127.0.0.1:1234/v1/chat/completions"))
            .timeout(Duration.ofMinutes(2)).header("Content-Type","application/json")
            .POST(HttpRequest.BodyPublishers.ofString(solicitud.toString())).build();
        var respuesta = HttpClient.newHttpClient().send(peticion,HttpResponse.BodyHandlers.ofString());
        if (respuesta.statusCode()!=200) throw new Exception("LM Studio respondió con código "+respuesta.statusCode()+". Revisa el servidor y el modelo.");
        String nota = JsonParser.parseString(respuesta.body()).getAsJsonObject().getAsJsonArray("choices").get(0)
            .getAsJsonObject().getAsJsonObject("message").get("content").getAsString().strip();
        String nombre = lider.substring(0,lider.lastIndexOf(": "));
        String unidades = lider.substring(lider.lastIndexOf(": ")+2).split(" ")[0];
        if (!nota.toLowerCase().contains(nombre.toLowerCase()) || !nota.matches("(?s).*\\b"+unidades+"\\b.*")) {
            nota = "Producto con más ventas: " + lider + ".";
        }
        return nota + "\n" + filas[1];
    }
}
