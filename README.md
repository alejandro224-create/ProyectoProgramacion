# Orbiter — Sistema de E-commerce y Gestión

Aplicación web desarrollada para la asignatura de **Programación Web** (UABCS) utilizando **HTML5**, **CSS3**, **JavaScript** y **PHP/MySQL**.

## URL pública
- Sitio desplegado: `https://alejandro-garcia.gamer.gd`

## Estructura del proyecto
- `index.html` / `css/index.css`: Inicio de sesión.
- `registro.html` / `css/registro.css`: Registro de nuevas cuentas.
- `catalogo.html` / `css/catalogo.css`: Catálogo de productos, búsqueda y agregado al carrito.
- `productos.html` / `css/productos.css`: Gestión de inventario (crear, editar y eliminar productos).
- `carrito.html` / `css/carrito.css`: Carrito de compras, cantidades, totales y confirmación de compra.
- `compras.html` / `css/compras.css`: Historial de compras y detalle.
- `usuarios.html` / `css/usuarios.css`: Administración de usuarios y roles.
- `reportes.html` / `css/reportes.css`: Indicadores (KPIs), ventas por periodo, top productos y clientes.
- `css/base.css` y `js/app.js`: Estilos base, estructura del layout y utilidades compartidas de API/sesión.
- `api/api.php`: Endpoints backend conectando frontend y base de datos MySQL.
- `export.sql`: Script de creación de tablas y datos iniciales de prueba.

## Instalación local y despliegue
1. Clona o descarga el repositorio en tu carpeta de servidor local (XAMPP/Apache) o súbelo a tu hosting (`htdocs`).
2. Importa `export.sql` en MySQL / phpMyAdmin para crear la base de datos y cargar los registros de prueba.
3. Configura las credenciales de conexión a la base de datos en `api/api.php` (host, usuario, contraseña y nombre de BD).
4. Accede desde el navegador a la URL local o pública.

## Cuentas de prueba
- **Administrador:** `admin@gmail.com`
- contraseña: `12345678`
- **Cliente:** `marta.habla@orbiter.com`
- o puede registrar una cuenta 
