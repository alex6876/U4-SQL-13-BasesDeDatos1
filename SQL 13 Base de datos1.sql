CREATE DATABASE IF NOT EXISTS alquiler_vehiculos_3fn;
USE alquiler_vehiculos_3fn;

CREATE TABLE Sucursales (
    id_codigo_sucursal VARCHAR(30) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(150) NOT NULL,
    ciudad VARCHAR(80) NOT NULL,
    codigo_postal VARCHAR(20)
);

CREATE TABLE Vehiculos (
    id_Patente VARCHAR(20) PRIMARY KEY,
    numero_chasis VARCHAR(40) NOT NULL UNIQUE,
    marca VARCHAR(60) NOT NULL,
    modelo VARCHAR(60) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    kilometraje INT NOT NULL
);

CREATE TABLE Clientes (
    id_DNI_pasaporte VARCHAR(30) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    licencia_conducir VARCHAR(40),
    fecha_vencimiento_licencia VARCHAR(30),
    telefono VARCHAR(40),
    tarjeta_credito VARCHAR(60)
);

CREATE TABLE Contratos_Alquiler (
    id_Contrato VARCHAR(30) PRIMARY KEY,
    id_DNI_pasaporte VARCHAR(30) NOT NULL,
    id_Patente VARCHAR(20) NOT NULL,
    id_codigo_sucursal_retiro VARCHAR(30) NOT NULL,
    id_codigo_sucursal_devolucion VARCHAR(30) NOT NULL,
    fecha_hora_retiro DATETIME NOT NULL,
    fecha_hora_devolucion_prevista DATETIME NOT NULL,
    fecha_hora_devolucion_real DATETIME,
    CONSTRAINT fk_contrato_cliente
        FOREIGN KEY (id_DNI_pasaporte) REFERENCES Clientes(id_DNI_pasaporte)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_contrato_vehiculo
        FOREIGN KEY (id_Patente) REFERENCES Vehiculos(id_Patente)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_contrato_sucursal_retiro
        FOREIGN KEY (id_codigo_sucursal_retiro) REFERENCES Sucursales(id_codigo_sucursal)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_contrato_sucursal_devolucion
        FOREIGN KEY (id_codigo_sucursal_devolucion) REFERENCES Sucursales(id_codigo_sucursal)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Siniestros (
    id_Siniestro VARCHAR(30) PRIMARY KEY,
    id_Contrato VARCHAR(30) NOT NULL,
    fecha DATE NOT NULL,
    descripcion VARCHAR(200) NOT NULL,
    costo_estimado DECIMAL(12, 2) NOT NULL,
    compania_aseguradora VARCHAR(100),
    CONSTRAINT fk_siniestro_contrato
        FOREIGN KEY (id_Contrato) REFERENCES Contratos_Alquiler(id_Contrato)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO Sucursales (id_codigo_sucursal, nombre, direccion, ciudad, codigo_postal) VALUES
    ('SUC-01', 'Centro Mendoza', 'San Martin 1200', 'Mendoza', '5500'),
    ('SUC-02', 'Aeropuerto', 'Acceso Norte s/n', 'Las Heras', '5539');

INSERT INTO Vehiculos (id_Patente, numero_chasis, marca, modelo, categoria, kilometraje) VALUES
    ('AD789FG', '9BW789', 'VW', 'Polo', 'Sedan', 34000),
    ('AE321HI', '8AD321', 'Toyota', 'Corolla', 'Sedan', 18500),
    ('AF654JK', '3FA654', 'Ford', 'Territory', 'SUV', 51200);

INSERT INTO Clientes (id_DNI_pasaporte, nombre, licencia_conducir, fecha_vencimiento_licencia, telefono, tarjeta_credito) VALUES
    ('35444555', 'Lucia Paz', 'B1', '08/2029', '261-5001', 'Visa 4500-xxxx'),
    ('P-889977', 'Marcos Silva', 'INTL', '11/2028', '261-5002', 'Master 5412-xxxx');

INSERT INTO Contratos_Alquiler (id_Contrato, id_DNI_pasaporte, id_Patente, id_codigo_sucursal_retiro, id_codigo_sucursal_devolucion, fecha_hora_retiro, fecha_hora_devolucion_prevista, fecha_hora_devolucion_real) VALUES
    ('CNT-101', '35444555', 'AD789FG', 'SUC-01', 'SUC-01', '2026-12-01 09:00:00', '2026-12-05 09:00:00', '2026-12-05 08:45:00'),
    ('CNT-102', '35444555', 'AE321HI', 'SUC-01', 'SUC-01', '2026-12-06 10:00:00', '2026-12-10 10:00:00', NULL),
    ('CNT-103', 'P-889977', 'AF654JK', 'SUC-02', 'SUC-02', '2026-12-02 15:00:00', '2026-12-08 15:00:00', NULL);

INSERT INTO Siniestros (id_Siniestro, id_Contrato, fecha, descripcion, costo_estimado, compania_aseguradora) VALUES
    ('SIN-50', 'CNT-101', '2026-12-03', 'Rayon guardabarros', 85000.00, 'Seguros Sur');

SELECT * FROM Vehiculos;

SELECT
    id_Contrato AS contrato,
    id_DNI_pasaporte AS cliente,
    id_Patente AS patente,
    fecha_hora_retiro AS retiro
FROM Contratos_Alquiler;

SELECT DISTINCT categoria
FROM Vehiculos;

SELECT id_Patente, marca, modelo, categoria, kilometraje
FROM Vehiculos
WHERE categoria = 'Sedan' AND kilometraje <= 35000;

SELECT id_DNI_pasaporte, nombre, tarjeta_credito
FROM Clientes
WHERE tarjeta_credito LIKE '%Visa%';

SELECT id_Contrato, id_Patente, fecha_hora_devolucion_real
FROM Contratos_Alquiler
WHERE fecha_hora_devolucion_real IS NULL;

SELECT id_Patente, marca, modelo, kilometraje
FROM Vehiculos
ORDER BY kilometraje DESC, id_Patente ASC;

SELECT id_Siniestro, id_Contrato, fecha, costo_estimado
FROM Siniestros
ORDER BY costo_estimado DESC;

UPDATE Contratos_Alquiler
SET fecha_hora_devolucion_real = '2026-12-08 14:30:00'
WHERE id_Contrato = 'CNT-103';

UPDATE Vehiculos
SET kilometraje = 51800
WHERE id_Patente = 'AF654JK';

DELETE FROM Siniestros
WHERE id_Siniestro = 'SIN-50';