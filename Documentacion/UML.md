# Casos de uso
```mermaid
flowchart LR
 Cajero --> Cobrar
 Cajero --> Devolver
 Encargado --> Inventario
 Encargado --> Reportes
```
# Clases
```mermaid
classDiagram
 MainController --> CajaService
 CajaService --> BaseDatos
 BaseDatos --|> ConexionBD
 Venta "1" *-- "*" DetalleVenta
 CajaService --> Producto
```
# Actividades
```mermaid
flowchart TD
 Buscar --> Agregar --> Pago
 Pago --> Validar{Stock disponible y pago válido}
 Validar -->|Sí| Guardar --> Ticket
 Validar -->|No| Corregir --> Pago
```
# Secuencia
```mermaid
sequenceDiagram
 actor Cajero
 Cajero->>MainController: Finalizar venta
 MainController->>CajaService: Cobrar
 CajaService->>BaseDatos: Guardar y descontar existencias
 BaseDatos-->>CajaService: Venta con folio
 CajaService-->>MainController: Venta
 MainController-->>Cajero: Ticket
```
