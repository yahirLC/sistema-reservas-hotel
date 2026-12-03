# Sistema de Reservas para Hotel

Aplicación de escritorio en **Java Swing** para administrar la operación de un hotel: reservaciones, cuartos, clientes, pagos, tickets y personal. Se desarrolló en la Universidad Veracruzana a partir de los requerimientos de un negocio real y se implementó en un motel de Manlio Fabio Altamirano, Veracruz.

**[▶ Probar la demo en el navegador](https://yahirlc.github.io/sistema-reservas-hotel/)**: no hay que instalar nada. Usuario `admin`, contraseña `admin`.

> La demo corre la misma aplicación de escritorio dentro del navegador con [CheerpJ](https://cheerpj.com/). Los datos son de prueba y se reinician al recargar la página. La primera carga tarda unos segundos.

## Funcionalidades

- **Inicio de sesión** con perfiles de acceso (Admin / Editor).
- **Cuartos**: alta, edición, baja y búsqueda por piso; tipos individual, matrimonial, familiar y fiesta; precio diario, estado (disponible/ocupado) e imagen.
- **Clientes**: registro, búsqueda, baja lógica y restauración de clientes eliminados.
- **Reservaciones**: fechas de reservación, ingreso y salida con cálculo automático del costo según los días y el precio del cuarto.
- **Pagos**: tipo de pago, IVA y total, con un ticket generado por cada pago. Una reservación pagada no se puede eliminar.
- **Trabajadores**: administración del personal, sus credenciales y su sueldo.

## Tecnologías

| Capa | Tecnología |
|---|---|
| Interfaz | Java Swing (NetBeans GUI Builder), FlatLaf, JCalendar |
| Lógica y datos | JDBC, SQL |
| Base de datos | H2 embebida en modo compatible con MySQL (versión original: MySQL/MariaDB) |
| Web | CheerpJ (ejecuta la JVM en el navegador con WebAssembly), GitHub Pages |

## Arquitectura

```
src/
├── Base/         Modelos de datos (Dcuarto, Dcliente, Dreserva, Dpago, Dtrabajador…)
├── Logico/       Acceso a datos: consultas SQL y conexión (Lcuarto, Lreserva, Lpago… / Conexion)
├── Trabajador/   Pantallas del sistema (Login, Menu, Cuartos, Clientes, Reservacion, Pago, Ticket…)
├── Cliente/      Punto de entrada y pantalla de bienvenida
├── Imagenes/     Recursos gráficos de la interfaz
└── db/hotel.sql  Esquema y datos de demostración
```

El código sigue una separación en capas: **modelos** (`Base`), **lógica y persistencia** (`Logico`) y **presentación** (`Trabajador`, `Cliente`).

## Ejecutar en local

Requisito: JDK 8 o superior.

```powershell
./build.ps1
java -jar dist/sistema-reservas-hotel.jar
```

La base de datos se crea sola en memoria al iniciar, así que no hace falta instalar un servidor MySQL.

## Estructura del repositorio

```
├── src/               Código fuente y recursos
├── lib/               Dependencias (H2, FlatLaf, JCalendar)
├── database/          Modelo entidad-relación (MySQL Workbench)
├── recursos/          Fotos de ejemplo de los cuartos
├── docs/              Versión web publicada en GitHub Pages
└── build.ps1          Script de compilación
```

## Autor

**Yahir Lagunes Ceballos**, Ingeniería en Informática, Universidad Veracruzana.
[LinkedIn](https://www.linkedin.com/in/yahir-lagunes-ceballos) · [GitHub](https://github.com/yahirLC)
