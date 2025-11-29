## 1. Instalación de Dependencias
Ejecuta en la terminal:
```bash
cd practica04
flutter pub get
```

## 2. Ejecutar la Aplicación

```bash
flutter run

flutter run -d [device_id]
```

## 3. Primeras Credenciales

### Acceso como Administrador
- **Email**: admin@inventario.com
- **Contraseña**: admin123

### Acceso como Vendedor
- **Email**: vendedor@inventario.com
- **Contraseña**: vend123

## 4. Flujo Básico

### Panel Administrador:
1. Maneja productos (CRUD)
2. Administra usuarios y roles
3. Visualiza reportes de ventas

### Panel Vendedor:
1. Consulta catálogo de productos
2. Agrega productos al carrito
3. Procesa ventas
4. Revisa historial de ventas

## 5. Base de Datos

Los datos se guardan automáticamente en SQLite local en:
- Android: `/data/data/com.example.practica04/databases/inventario.db`
- iOS: `Documents/inventario.db`

## 6. Solución de Problemas

**Error de dependencias**:
```bash
flutter clean
flutter pub get
flutter pub upgrade
```

**Error de SQLite**:
- Reiniciar la aplicación
- Limpiar caché: `flutter clean`

**Login no funciona**:
- Verificar credenciales exactas
- Crear nuevo usuario desde admin si es necesario

## 7. Estructura de Carpetas

```
lib/
├── models/         → Clases de datos
├── database/       → Repositorios y helper
├── providers/      → State management
├── screens/        → Interfaz de usuario
└── main.dart       → Punto de entrada
```

## 8. Funcionalidades Principales

✅ CRUD de Productos  
✅ CRUD de Usuarios  
✅ Sistema de Ventas  
✅ Gestión de Carrito  
✅ Reportes  
✅ Autenticación por Rol  
✅ Búsqueda de Productos  
✅ Historial de Ventas 