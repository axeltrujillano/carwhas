-- WashControl - esquema PostgreSQL (equivalente a todos los scripts T-SQL anteriores).
-- Se ejecuta de forma segura en cada arranque: CREATE IF NOT EXISTS + inserciones idempotentes.

CREATE SCHEMA IF NOT EXISTS dbo;
SET search_path TO dbo, public;

-- ---------------------------------------------------------------------
-- Catálogos base
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS dbo.rol (
    id_rol SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS dbo.cliente (
    id SERIAL PRIMARY KEY,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    dni CHAR(8) NOT NULL UNIQUE,
    telefono VARCHAR(20) NOT NULL,
    email VARCHAR(150),
    placa VARCHAR(20),
    estado BOOLEAN NOT NULL DEFAULT TRUE,
    fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS dbo.usuario (
    id_usuario SERIAL PRIMARY KEY,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    dni CHAR(8) NOT NULL UNIQUE,
    email VARCHAR(150),
    usuario VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    id_rol INT NOT NULL REFERENCES dbo.rol(id_rol),
    estado BOOLEAN NOT NULL DEFAULT TRUE,
    fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    foto VARCHAR(255),
    id_cliente INT REFERENCES dbo.cliente(id)
);

CREATE UNIQUE INDEX IF NOT EXISTS uq_usuario_id_cliente
    ON dbo.usuario(id_cliente) WHERE id_cliente IS NOT NULL;

CREATE TABLE IF NOT EXISTS dbo.servicio (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    descripcion VARCHAR(500) NOT NULL,
    precio VARCHAR(20) NOT NULL,
    duracion_minutos INT NOT NULL,
    estado BOOLEAN NOT NULL DEFAULT TRUE,
    fecha_creacion TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fecha_actualizacion TIMESTAMP,
    imagen VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS dbo.vehiculo (
    id SERIAL PRIMARY KEY,
    placa VARCHAR(20) NOT NULL UNIQUE,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    color VARCHAR(30) NOT NULL,
    anio VARCHAR(4) NOT NULL,
    id_cliente INT NOT NULL REFERENCES dbo.cliente(id),
    estado BOOLEAN NOT NULL DEFAULT TRUE,
    fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tipo VARCHAR(30),
    foto VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS dbo.reserva (
    id SERIAL PRIMARY KEY,
    id_cliente INT NOT NULL REFERENCES dbo.cliente(id),
    id_vehiculo INT NOT NULL REFERENCES dbo.vehiculo(id),
    id_servicio INT NOT NULL REFERENCES dbo.servicio(id),
    id_empleado INT REFERENCES dbo.usuario(id_usuario),
    fecha_reserva VARCHAR(10) NOT NULL,
    hora VARCHAR(5) NOT NULL,
    estado_reserva VARCHAR(20) NOT NULL DEFAULT 'Pendiente',
    monto NUMERIC(10,2) NOT NULL DEFAULT 0,
    fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    indicaciones VARCHAR(500),
    estado_servicio VARCHAR(30) NOT NULL DEFAULT 'Reserva pendiente',
    fecha_actualizacion TIMESTAMP,
    calificacion INT,
    comentario VARCHAR(500)
);

CREATE INDEX IF NOT EXISTS ix_reserva_empleado
    ON dbo.reserva(id_empleado, fecha_reserva);
CREATE INDEX IF NOT EXISTS ix_reserva_disponibilidad
    ON dbo.reserva(fecha_reserva, hora, estado_reserva);

CREATE TABLE IF NOT EXISTS dbo.notificacion (
    id SERIAL PRIMARY KEY,
    id_usuario INT NOT NULL REFERENCES dbo.usuario(id_usuario),
    id_reserva INT REFERENCES dbo.reserva(id),
    titulo VARCHAR(150) NOT NULL,
    mensaje VARCHAR(500) NOT NULL,
    tipo VARCHAR(30) NOT NULL DEFAULT 'info',
    leido BOOLEAN NOT NULL DEFAULT FALSE,
    fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS ix_notificacion_usuario
    ON dbo.notificacion(id_usuario, leido, id DESC);

CREATE TABLE IF NOT EXISTS dbo.password_reset (
    id SERIAL PRIMARY KEY,
    id_usuario INT NOT NULL REFERENCES dbo.usuario(id_usuario),
    token VARCHAR(100) NOT NULL UNIQUE,
    fecha_creacion TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fecha_expira TIMESTAMP NOT NULL,
    usado BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE IF NOT EXISTS dbo.configuracion (
    clave VARCHAR(50) PRIMARY KEY,
    valor VARCHAR(100) NOT NULL,
    descripcion VARCHAR(200)
);

-- ---------------------------------------------------------------------
-- Datos iniciales
-- ---------------------------------------------------------------------
INSERT INTO dbo.rol (nombre) VALUES ('Administrador'), ('Usuario') ON CONFLICT (nombre) DO NOTHING;

INSERT INTO dbo.cliente (nombres, apellidos, dni, telefono, email, placa)
VALUES
    ('Juan', 'Perez Gomez', '12345678', '987654321', 'juan@email.com', 'ABC-123'),
    ('Maria', 'Lopez Ruiz', '87654321', '912345678', 'maria@email.com', 'XYZ-789'),
    ('Carlos', 'Diaz Flores', '11223344', '955667788', 'carlos@email.com', 'MNO-456')
ON CONFLICT (dni) DO NOTHING;

INSERT INTO dbo.usuario
    (nombres, apellidos, dni, email, usuario, password, id_rol, estado)
SELECT 'Administrador', 'General', '00000000', 'admin@plantillaweb.local', 'admin',
       '$2a$11$roryx6Dedpqu5TL.FtpuU.H0UjPCAl3lqCXzeJTq6uN/bJBhwhI3u',
       r.id_rol, TRUE
FROM dbo.rol r WHERE r.nombre = 'Administrador'
ON CONFLICT (usuario) DO NOTHING;

INSERT INTO dbo.usuario
    (nombres, apellidos, dni, email, usuario, password, id_rol, estado)
SELECT 'Jorge', 'Admin Lopez', '11223344', 'jorge@carwahs.com', 'jorge.admin2',
       '$2a$11$f58MlMKdS0RdE9.OAFezG.o.kK6nadlo5KOpzhx1Y7wx02pdQroI.',
       r.id_rol, TRUE
FROM dbo.rol r WHERE r.nombre = 'Administrador'
ON CONFLICT (usuario) DO NOTHING;

INSERT INTO dbo.usuario
    (nombres, apellidos, dni, email, usuario, password, id_rol, estado)
SELECT 'Carlos', 'Vendedor Perez', '12345678', 'carlos@carwahs.com', 'carlos.vendedor',
       '$2a$11$VkwapV5lJ748CpHPlwX/Q.98pwUkiXztj7ADiPknLc3gr7eGmQYLK',
       r.id_rol, TRUE
FROM dbo.rol r WHERE r.nombre = 'Usuario'
ON CONFLICT (usuario) DO NOTHING;

INSERT INTO dbo.usuario
    (nombres, apellidos, dni, email, usuario, password, id_rol, estado)
SELECT 'Maria', 'Cliente Garcia', '87654321', 'maria@carwahs.com', 'maria.cliente',
       '$2a$11$VkwapV5lJ748CpHPlwX/Q.98pwUkiXztj7ADiPknLc3gr7eGmQYLK',
       r.id_rol, TRUE
FROM dbo.rol r WHERE r.nombre = 'Usuario'
ON CONFLICT (usuario) DO NOTHING;

INSERT INTO dbo.servicio (nombre, descripcion, precio, duracion_minutos, imagen)
SELECT v.nombre, v.descripcion, v.precio, v.duracion_minutos, v.imagen
FROM (VALUES
    ('Lavado Rápido', 'Lavado exterior + aspirado rápido', '10.00', 20, '/assets/images/wash/lavado-rapido.jpg'),
    ('Aspirado', 'Aspirado completo interior', '5.00', 15, '/assets/images/wash/aspirado.jpg'),
    ('Encerado', 'Encerado completo con cera premium', '20.00', 45, '/assets/images/wash/detallado.jpg'),
    ('Limpieza Motor', 'Limpieza y desengrasado de motor', '30.00', 60, '/assets/images/wash/limpieza-motor.jpg'),
    ('Pulido Faros', 'Pulido y restauración de faros', '15.00', 30, '/assets/images/wash/detallado.jpg')
) AS v(nombre, descripcion, precio, duracion_minutos, imagen)
WHERE NOT EXISTS (SELECT 1 FROM dbo.servicio s WHERE s.nombre = v.nombre);

INSERT INTO dbo.vehiculo (placa, marca, modelo, color, anio, id_cliente)
SELECT v.placa, v.marca, v.modelo, v.color, v.anio, c.id
FROM (VALUES
    ('ABC-123', 'Toyota', 'Yaris', 'Blanco', '2020', '12345678'),
    ('XYZ-789', 'Hyundai', 'Tucson', 'Negro', '2021', '87654321'),
    ('MNO-456', 'Kia', 'Rio', 'Rojo', '2019', '11223344')
) AS v(placa, marca, modelo, color, anio, dni)
JOIN dbo.cliente c ON c.dni = v.dni
ON CONFLICT (placa) DO NOTHING;

INSERT INTO dbo.reserva
    (id_cliente, id_vehiculo, id_servicio, fecha_reserva, hora, estado_reserva, monto)
SELECT c.id, v.id, s.id, TO_CHAR(CURRENT_DATE, 'YYYY-MM-DD'), '09:00', 'Confirmada', 10.00
FROM dbo.cliente c
CROSS JOIN dbo.vehiculo v
CROSS JOIN dbo.servicio s
WHERE c.dni = '12345678' AND v.placa = 'ABC-123' AND s.nombre = 'Lavado Rápido'
  AND NOT EXISTS (
      SELECT 1 FROM dbo.reserva r
      WHERE r.id_cliente = c.id AND r.id_vehiculo = v.id AND r.id_servicio = s.id
        AND r.fecha_reserva = TO_CHAR(CURRENT_DATE, 'YYYY-MM-DD') AND r.hora = '09:00'
  );

INSERT INTO dbo.reserva
    (id_cliente, id_vehiculo, id_servicio, fecha_reserva, hora, estado_reserva, monto)
SELECT c.id, v.id, s.id, TO_CHAR(CURRENT_DATE, 'YYYY-MM-DD'), '10:30', 'Pendiente', 20.00
FROM dbo.cliente c
CROSS JOIN dbo.vehiculo v
CROSS JOIN dbo.servicio s
WHERE c.dni = '87654321' AND v.placa = 'XYZ-789' AND s.nombre = 'Encerado'
  AND NOT EXISTS (
      SELECT 1 FROM dbo.reserva r
      WHERE r.id_cliente = c.id AND r.id_vehiculo = v.id AND r.id_servicio = s.id
        AND r.fecha_reserva = TO_CHAR(CURRENT_DATE, 'YYYY-MM-DD') AND r.hora = '10:30'
  );

INSERT INTO dbo.reserva
    (id_cliente, id_vehiculo, id_servicio, fecha_reserva, hora, estado_reserva, monto)
SELECT c.id, v.id, s.id, TO_CHAR(CURRENT_DATE + 1, 'YYYY-MM-DD'), '14:00', 'Confirmada', 30.00
FROM dbo.cliente c
CROSS JOIN dbo.vehiculo v
CROSS JOIN dbo.servicio s
WHERE c.dni = '11223344' AND v.placa = 'MNO-456' AND s.nombre = 'Limpieza Motor'
  AND NOT EXISTS (
      SELECT 1 FROM dbo.reserva r
      WHERE r.id_cliente = c.id AND r.id_vehiculo = v.id AND r.id_servicio = s.id
        AND r.fecha_reserva = TO_CHAR(CURRENT_DATE + 1, 'YYYY-MM-DD') AND r.hora = '14:00'
  );

INSERT INTO dbo.configuracion (clave, valor, descripcion)
VALUES
    ('hora_apertura', '09:00', 'Primer inicio de franja ofrecido a los clientes'),
    ('hora_cierre', '18:00', 'Los servicios deben terminar a esta hora'),
    ('intervalo_minutos', '30', 'Separación entre horarios ofrecidos'),
    ('capacidad_por_franja', '1', 'Reservas simultáneas admitidas por franja')
ON CONFLICT (clave) DO NOTHING;
