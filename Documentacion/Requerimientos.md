# Talavera Coffee Shop
## 1. Introducción
Punto de venta para registrar pedidos, existencias, cobros y devoluciones de una cafetería. POS significa punto de venta; JDBC conecta Java con la base y MVC separa modelo, vista y controlador. El alcance incluye una caja local y reportes por periodo.
## 2. Negocio
La carta de Talavera sirve de referencia para bebidas, presentaciones y platillos. Los combos adicionales son datos de práctica. La entrevista real debe confirmar cómo se registran ventas, quién ajusta inventario y qué reportes consulta el encargado.
## 3. Requisitos
Siguiendo ISO/IEC/IEEE 29148, cada requisito tiene una acción observable. RF1: buscar por nombre y seleccionar presentación. RF2: registrar compras, salidas y ajustes. RF3: cobrar y guardar folio y detalle. RF4: devolver solo el saldo disponible. RF5: consultar y exportar reportes. RF6: revisar la nota de IA antes de incluirla. Con referencia a ISO/IEC 25010: usabilidad mediante búsqueda y avisos; fiabilidad mediante transacciones; mantenibilidad mediante separación MVC. Criterios de aceptación: una venta descuenta exactamente la cantidad cobrada, una devolución fallida conserva el inventario y un PDF conserva las cifras de la consulta.
## 4. UML
Diagramas en UML.md.
## 5. Interfaces y UX
Caja: el cajero busca, selecciona presentación y confirma el precio antes de agregar. Productos: el encargado selecciona una fila para editar. Inventario: consulta existencias y mínimo antes de registrar el movimiento. Ventas del día: el folio permite recuperar el ticket. Devoluciones: se muestra el saldo antes de confirmar. Reportes: el encargado elige fechas y revisa la página antes de exportar. El azul oscuro identifica títulos y acciones principales. Mejora incorporada: mostrar coincidencias al escribir. Registrar las observaciones de tres usuarios reales.
## 6. Arquitectura
Java 21 y JavaFX cargan Main.fxml. MainController coordina la interfaz, CajaService calcula la venta y BaseDatos persiste los cambios mediante JDBC. Producto y DetalleVenta identifican qué se vendió y a qué precio. Movimiento conserva las entradas y salidas. Devolucion y RenglonDev conservan el reembolso por folio.
## 7. Evidencia de IA
Petición del desarrollo: “agrega la IA llama su menu tambien”. Se incorporó el selector local. En la prueba anterior, temperatura 5 produjo 16 cafés frente a 4 registrados. Se redujo a 0.1 y se separaron los importes SQL del texto generado. El código está en AnalisisVentas.java; el equipo debe anexar capturas de su ejecución y las correcciones manuales que realmente realice.
## 8. Conversión a Rust
Módulo elegido: total del ticket. Instrucción de conversión: conservar descuento, impuesto y redondeo por unidad antes de multiplicar por cantidad. Java usa BigDecimal; Rust usa enteros de 64 bits en centavos. Sumar 50 antes de dividir entre 100 reproduce el redondeo de importes positivos. Separar el cálculo de la pantalla permite comparar la misma operación en ambos lenguajes. Caso para demostrar: precio 4000 centavos, cantidad 3, descuento 10 e impuesto 16; total esperado $125.28.
## 9. Conclusiones
La misma venta alimenta el inventario y los reportes. La nota del modelo se puede revisar sin modificar los importes. La validación final corresponde al equipo.
