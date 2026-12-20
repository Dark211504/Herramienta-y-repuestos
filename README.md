# Herramientas & Repuestos Pro — Gestión con Django y MySQL

Aplicación web desarrollada en **Python, Django y MySQL** para la gestión de proveedores y órdenes de servicio de una maestranza y distribuidora de repuestos.

## Funcionalidades
- **Panel administrativo (`/admin/`):** CRUD completo para `Proveedor` y `OrdenServicio` con búsqueda, filtros y columnas personalizadas.
- **Vistas públicas:** visualización responsiva con Bootstrap de proveedores (`/proveedores/`) y órdenes de servicio (`/ordenes/`), con manejo de estado vacío.
- **Persistencia en MySQL:** integración mediante `PyMySQL` y respaldo de base de datos incluido (`prueba.sql`).

## Tecnologías
- Python
- Django
- MySQL / PyMySQL
- Bootstrap / HTML5

## Cómo ejecutarlo en local
1. Clonar el repositorio:
   ```bash
   git clone [https://github.com/Dark211504/](https://github.com/Dark211504/)<nombre-del-repo>.git
   cd <nombre-del-repo>
