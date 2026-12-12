# Sistema de Gestión de Inventario

Aplicación de consola desarrollada en **Bash** y **PostgreSQL** para controlar en tiempo real el flujo de mercancías de un almacén. Permite cargar catálogos desde CSV, consultar valoraciones y alertas de stock bajo, reabastecer unidades y gestionar tanto ventas individuales como carritos de compra múltiples con actualización automática en base de datos.

---

## Estructura del Proyecto

### Datos y Respaldo
- `products.csv`: Archivo delimitado por comas con el inventario inicial (nombre, categoría, unidades en stock y precio unitario).
- `backup.sql`: Volcado SQL con la estructura y datos de la base de datos para restauraciones rápidas.

### Scripts de Gestión
- `insert_data.sh`: Reinicia las tablas en PostgreSQL e importa los registros desde `products.csv`.
- `queries.sh`: Muestra métricas clave en terminal: catálogo total, valoración económica, desglose por categoría y alertas de reposición.
- `restock.sh`: Busca coincidencias en el inventario para sumar nuevas entradas de mercancía.
- `sell.sh`: Procesa ventas unitarias rápidas validando existencias y descontando el stock al instante.
- `batch_sell.sh`: Gestiona un carrito de compra múltiple con reserva temporal de stock, cálculo decimal con `awk`, ticket detallado y confirmación antes de actualizar PostgreSQL.
- `menu.sh`: Interfaz principal que centraliza todas las operaciones en un bucle interactivo.

---

## Requisitos

- **PostgreSQL** instalado y en ejecución.
- **Bash** (o **Git Bash** en Windows).
- Permisos de ejecución en los scripts locales.

---

## Instalación y Uso

1. **Conceder permisos de ejecución** a todos los scripts:
   ```bash
   chmod +x *.sh
   ```

2. **Inicializar la base de datos** cargando el catálogo desde `products.csv`:
   ```bash
   ./insert_data.sh
   ```

3. **Arrancar el programa** desde el menú principal:
   ```bash
   ./menu.sh
   ```

---

## Ejemplo de Salida (Carrito de Compra)

```text
==========================================
           RESUMEN DEL CARRITO            
==========================================
1. Tarjeta Grafica Gigabyte Radeon RX 7600 | Cant: 2 x 269.00 € = 538.00 €
2. Ventilador Caja Corsair AF120 LED 120mm   | Cant: 2 x 12.90 €  = 25.80 €
------------------------------------------
TOTAL A PAGAR: 563.80 €
==========================================

¿Desea confirmar y procesar esta venta? (s/n): s
¡Venta completada con éxito!
```