-- Esquema y datos de demostración para la base H2 embebida (modo compatible con MySQL).
-- Se carga automáticamente la primera vez que la aplicación abre la conexión.

CREATE SCHEMA IF NOT EXISTS hotel;
SET SCHEMA hotel;

CREATE TABLE persona (
  idPersona INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(45) NOT NULL,
  a_paterno VARCHAR(45) NOT NULL,
  a_materno VARCHAR(45) NOT NULL,
  fecha_nacimiento VARCHAR(50) NOT NULL,
  telefono VARCHAR(45) UNIQUE,
  correo VARCHAR(45) UNIQUE,
  personastatus INT DEFAULT 0
);

CREATE TABLE cliente (
  idPersona INT PRIMARY KEY,
  CodigoCliente VARCHAR(45) NOT NULL UNIQUE,
  ClienteStatus INT DEFAULT 0
);

CREATE TABLE trabajador (
  idPersona INT PRIMARY KEY,
  login VARCHAR(45) NOT NULL UNIQUE,
  contraseña VARCHAR(45) NOT NULL,
  acceso VARCHAR(45) NOT NULL,
  sueldo DECIMAL(9,2) NOT NULL
);

CREATE TABLE cuarto (
  idCuarto INT AUTO_INCREMENT PRIMARY KEY,
  numero VARCHAR(4) NOT NULL,
  piso VARCHAR(2) NOT NULL,
  descripcion VARCHAR(255),
  caracteristicas VARCHAR(512),
  precio_diario DECIMAL(7,2) NOT NULL,
  estado VARCHAR(15) NOT NULL,
  tipocuarto VARCHAR(20) NOT NULL,
  nomimagen VARCHAR(255) DEFAULT '',
  imagen BLOB
);

CREATE TABLE reservacion (
  idReservacion INT AUTO_INCREMENT PRIMARY KEY,
  fecha_reservacion VARCHAR(50) NOT NULL,
  fecha_ingreso VARCHAR(50) NOT NULL,
  fecha_salida VARCHAR(50) NOT NULL,
  costo_total DECIMAL(9,2) NOT NULL,
  idCliente INT NOT NULL,
  idCuarto INT NOT NULL,
  estado VARCHAR(15) NOT NULL,
  tipo VARCHAR(20) NOT NULL,
  idTrabajador INT NOT NULL
);

CREATE TABLE pago (
  idPago INT AUTO_INCREMENT PRIMARY KEY,
  tipo VARCHAR(45) NOT NULL,
  monto DECIMAL(9,2) NOT NULL,
  idReservacion INT NOT NULL,
  fecha_pago VARCHAR(50) NOT NULL,
  no_comprobante VARCHAR(11),
  iva DECIMAL(9,2) NOT NULL,
  total DECIMAL(9,2),
  -- Una reservación pagada no se puede eliminar (la app muestra un aviso).
  FOREIGN KEY (idReservacion) REFERENCES reservacion(idReservacion)
);

-- Usuarios de demostración: admin / admin y recepcion / 1234
INSERT INTO persona (idPersona, nombre, a_paterno, a_materno, fecha_nacimiento, telefono, correo) VALUES
(1, 'Admin', 'Demo', 'Hotel', 'Mon Jan 01 00:00:00 CST 1990', '2290000001', 'admin@hotel.demo'),
(2, 'Laura', 'Recepción', 'Demo', 'Sat Jun 15 00:00:00 CST 1996', '2290000002', 'recepcion@hotel.demo'),
(3, 'Carlos', 'Pérez', 'Gómez', 'Tue Mar 10 00:00:00 CST 1985', '2291112233', 'carlos@correo.demo'),
(4, 'María', 'López', 'Hernández', 'Fri Aug 22 00:00:00 CST 1992', '2294445566', 'maria@correo.demo');

INSERT INTO trabajador (idPersona, login, contraseña, acceso, sueldo) VALUES
(1, 'admin', 'admin', 'Admin', 15000.00),
(2, 'recepcion', '1234', 'Editor', 9000.00);

INSERT INTO cliente (idPersona, CodigoCliente) VALUES
(3, '1'),
(4, '2');

ALTER TABLE persona ALTER COLUMN idPersona RESTART WITH 5;

INSERT INTO cuarto (numero, piso, descripcion, caracteristicas, precio_diario, estado, tipocuarto) VALUES
('1', '6', 'Cuarto individual para quien viaja solo: cama doble, escritorio, TV y baño privado.', '-Para una persona
-Cuarto pequeño', 100.00, 'Disponible', 'Individual'),
('2', '6', 'Cuarto individual con cama doble, escritorio, TV y baño privado con ducha de hidromasaje.', '-Para una persona
-Cuarto pequeño', 100.00, 'Disponible', 'Individual'),
('3', '6', 'Cuarto individual con cama doble, escritorio, TV y baño privado con ducha de hidromasaje.', '-Para una persona
-Cuarto pequeño', 100.00, 'Disponible', 'Individual'),
('4', '5', 'Cuarto individual acogedor con cama doble, escritorio, TV y baño privado.', '-Para una persona
-Cuarto pequeño', 100.00, 'Disponible', 'Individual'),
('5', '5', 'Cuarto matrimonial con cama king size, chimenea, sofá cama y bañera de hidromasaje.', '-Para 2 personas
-Perfecto para recién casados', 200.00, 'Disponible', 'Matrimonial'),
('6', '5', 'Cuarto matrimonial con cama king size, chimenea, sofá cama y bañera de hidromasaje.', '-Para 2 personas
-Perfecto para recién casados', 200.00, 'Disponible', 'Matrimonial'),
('7', '4', 'Cuarto matrimonial con cama king size, chimenea, sofá cama y bañera de hidromasaje.', '-Para 2 personas
-Perfecto para recién casados', 200.00, 'Disponible', 'Matrimonial'),
('8', '4', 'Cuarto matrimonial con cama king size, chimenea, sofá cama y bañera de hidromasaje.', '-Para 2 personas
-Perfecto para recién casados', 200.00, 'Disponible', 'Matrimonial'),
('9', '3', 'Cuarto familiar: dos habitaciones conectadas, cada una con cama doble y baño, más sala con sofá cama y TV.', '-Para 3 personas
-Vacaciones en familia', 300.00, 'Disponible', 'Familiar'),
('10', '3', 'Cuarto familiar: dos habitaciones conectadas, cada una con cama doble y baño, más sala con sofá cama y TV.', '-Para 3 personas
-Vacaciones en familia', 300.00, 'Disponible', 'Familiar'),
('11', '2', 'Cuarto familiar amplio con dos habitaciones conectadas y baño privado en cada una.', '-Para 3 personas
-Vacaciones en familia', 300.00, 'Disponible', 'Familiar'),
('12', '2', 'Cuarto familiar amplio con dos habitaciones conectadas y baño privado en cada una.', '-Para 3 personas
-Vacaciones en familia', 300.00, 'Disponible', 'Familiar'),
('13', '1', 'Cuarto de fiesta con cama king size, mesa de billar, bar y terraza con vista panorámica.', '-Para más de 4 personas (6 límite)
-Ideal para fiestas', 400.00, 'Disponible', 'Fiesta'),
('14', '1', 'Cuarto de fiesta con cama king size, mesa de billar, bar y terraza con vista panorámica.', '-Para más de 4 personas (6 límite)
-Ideal para fiestas', 400.00, 'Disponible', 'Fiesta');
