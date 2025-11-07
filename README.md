# 🍕 Campus Pizza - Sistema de Gestión de Pedidos

Sistema de base de datos para la gestión integral de una pizzería, incluyendo productos, pedidos, clientes y análisis de ventas.

## 📋 Descripción

Campus Pizza es una base de datos MySQL diseñada para administrar todos los aspectos operativos de una pizzería, desde el inventario de productos hasta el seguimiento de pedidos y análisis de patrones de venta.

## 🗃️ Estructura de la Base de Datos

### Tablas Principales

#### **productos**
Almacena el catálogo de productos disponibles.
- `id_producto` (PK)
- `nombre`
- `tipo` (Pizza, Panzarotti, Bebida, Postre, Otro)
- `precio`
- `descripcion`
- `ingredientes`

#### **clientes**
Información de los clientes registrados.
- `id_cliente` (PK)
- `nombre`
- `direccion`
- `telefono`
- `correo`

#### **pedidos**
Registro de todos los pedidos realizados.
- `id_pedido` (PK)
- `id_cliente` (FK)
- `fecha`
- `tipo_pedido` (En el lugar, Para llevar)
- `estado` (Pendiente, Entregado, Cancelado, En camino)

#### **detalle_pedido**
Detalle de productos por pedido.
- `id_detalle` (PK)
- `id_pedido` (FK)
- `id_producto` (FK)
- `cantidad`
- `precio_unitario`

#### **ingredientes**
Catálogo de ingredientes disponibles.
- `id_ingrediente` (PK)
- `nombre`
- `descripcion`

#### **adiciones**
Extras que se pueden agregar a los productos.
- `id_adicion` (PK)
- `nombre`
- `precio_extra`

#### **combos**
Ofertas especiales de productos combinados.
- `id_combo` (PK)
- `nombre`
- `descripcion`
- `precio`

### Tablas de Relación

- **producto_adicion**: Relaciona productos con sus posibles adiciones
- **combo_producto**: Define qué productos incluye cada combo

## 🚀 Instalación

1. Asegúrate de tener MySQL instalado en tu sistema
2. Ejecuta el script SQL:

```bash
mysql -u tu_usuario -p < Campus_pizza.sql
```

3. La base de datos se creará automáticamente con datos de ejemplo

## 📊 Consultas y Análisis Incluidos

El sistema incluye múltiples consultas analíticas pre-configuradas:

### Análisis de Ventas
- ✅ Productos más vendidos
- ✅ Rendimiento de combos
- ✅ Ingresos por categoría de producto
- ✅ Ventas por día de la semana
- ✅ Promedio de ingresos diarios

### Análisis de Clientes
- ✅ Clientes frecuentes (más de 5 pedidos al mes)
- ✅ Clientes que usan ambos servicios (local y para llevar)
- ✅ Promedio de pizzas por cliente
- ✅ Clientes que más personalizan sus pedidos

### Análisis de Productos
- ✅ Adiciones más populares
- ✅ Productos más personalizados
- ✅ Porcentaje de productos no elaborados vs elaborados
- ✅ Ventas por tipo de producto

### Análisis de Pedidos
- ✅ Distribución de pedidos (local vs para llevar)
- ✅ Pedidos con más de 3 productos diferentes
- ✅ Día con más pedidos para llevar
- ✅ Total de combos vendidos mensualmente

## 💾 Datos de Ejemplo

La base de datos incluye datos de muestra:
- 5 clientes registrados
- 7 productos (pizzas y bebidas)
- 10 ingredientes
- 5 adiciones
- 3 combos promocionales
- 5 pedidos de ejemplo con sus detalles

## 🔧 Configuración

La base de datos utiliza:
- Motor de almacenamiento: **InnoDB**
- Conjunto de caracteres: **UTF-8**
- Integridad referencial mediante Foreign Keys

## 📈 Casos de Uso

Este sistema permite:
1. Gestionar el catálogo de productos y precios
2. Registrar y seguir pedidos en tiempo real
3. Administrar información de clientes
4. Crear combos promocionales
5. Analizar patrones de venta y comportamiento del cliente
6. Calcular ingresos por diferentes dimensiones (producto, día, tipo)
7. Identificar productos y adiciones más rentables

## 🛠️ Requisitos Técnicos

- MySQL 5.7 o superior
- Motor InnoDB habilitado
- Permisos de CREATE DATABASE y CREATE TABLE

## 📝 Notas

- Los precios están en pesos colombianos (COP)
- Los estados de pedido permiten seguimiento completo del flujo
- El sistema soporta personalización mediante adiciones
- Las relaciones many-to-many están correctamente normalizadas