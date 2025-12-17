/* ======================================================
   BASE DE DATOS: MiTViajes
   MODELO FÍSICO + DATOS AMPLIADOS
   ====================================================== */

CREATE DATABASE MiTViajes2;
GO
USE MiTViajes2;
GO

/* =========================
   CLIENTE
   ========================= */
CREATE TABLE Cliente (
    id_cliente INT IDENTITY PRIMARY KEY,
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    dni CHAR(8) UNIQUE,
    telefono VARCHAR(15),
    direccion VARCHAR(100),
    email VARCHAR(100)
);

/* =========================
   PAQUETE TURISTICO
   ========================= */
CREATE TABLE Paquete_Turistico (
    id_paquete INT IDENTITY PRIMARY KEY,
    nombre_paquete VARCHAR(100),
    descripcion VARCHAR(255),
    precio DECIMAL(10,2),
    duracion VARCHAR(50)
);

/* =========================
   RESERVA
   ========================= */
CREATE TABLE Reserva (
    id_reserva INT IDENTITY PRIMARY KEY,
    fecha_reserva DATE,
    estado_reserva VARCHAR(30),
    total_reserva DECIMAL(10,2),
    id_cliente INT,
    id_paquete INT,
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
    FOREIGN KEY (id_paquete) REFERENCES Paquete_Turistico(id_paquete)
);

/* =========================
   VUELO
   ========================= */
CREATE TABLE Vuelo (
    id_vuelo INT IDENTITY PRIMARY KEY,
    aerolinea VARCHAR(50),
    numero_vuelo VARCHAR(20),
    origen VARCHAR(50),
    destino VARCHAR(50),
    fecha DATE,
    hora TIME,
    precio DECIMAL(10,2),
    id_paquete INT,
    FOREIGN KEY (id_paquete) REFERENCES Paquete_Turistico(id_paquete)
);

/* =========================
   HOTEL
   ========================= */
CREATE TABLE Hotel (
    id_hotel INT IDENTITY PRIMARY KEY,
    nombre_hotel VARCHAR(100),
    categoria INT,
    ubicacion VARCHAR(100),
    precio_total DECIMAL(10,2),
    id_paquete INT,
    FOREIGN KEY (id_paquete) REFERENCES Paquete_Turistico(id_paquete)
);

/* =========================
   PAGO
   ========================= */
CREATE TABLE Pago (
    id_pago INT IDENTITY PRIMARY KEY,
    fecha_pago DATE,
    monto DECIMAL(10,2),
    metodo_pago VARCHAR(50),
    id_reserva INT,
    FOREIGN KEY (id_reserva) REFERENCES Reserva(id_reserva)
);

/* =========================
   DETALLE PAGO
   ========================= */
CREATE TABLE DetallePago (
    id_detalle INT IDENTITY PRIMARY KEY,
    num_comprobante VARCHAR(50),
    tipo_comprobante VARCHAR(30),
    entidad_bancaria VARCHAR(50),
    num_operacion VARCHAR(50),
    observacion VARCHAR(255),
    id_pago INT UNIQUE,
    FOREIGN KEY (id_pago) REFERENCES Pago(id_pago)
);

/* ======================================================
   INSERCIÓN DE DATOS
   ====================================================== */

-- CLIENTES (10)
INSERT INTO Cliente VALUES
('Ana','Pérez','12345678','987654321','Av Lima 123','ana@mail.com'),
('Luis','Gómez','87654321','912345678','Jr Cusco 456','luis@mail.com'),
('María','Torres','11223344','999111222','Av Grau 321','maria@mail.com'),
('Carlos','Rojas','55667788','988776655','Av Arequipa 654','carlos@mail.com'),
('Lucía','Mendoza','99887766','977665544','Jr Puno 789','lucia@mail.com'),
('Pedro','Salas','44556677','955443322','Av Brasil 111','pedro@mail.com'),
('Rosa','Huamán','33445566','944332211','Av La Marina 222','rosa@mail.com'),
('Jorge','Castro','22113344','933221100','Jr Ayacucho 333','jorge@mail.com'),
('Elena','Vargas','66778899','922110099','Av Bolívar 444','elena@mail.com'),
('Miguel','Flores','88990011','911009988','Av Colonial 555','miguel@mail.com');

-- PAQUETES (5)
INSERT INTO Paquete_Turistico VALUES
('Paquete Cusco','Tour completo a Cusco',1500,'5 días'),
('Paquete Arequipa','Colca y ciudad blanca',1200,'4 días'),
('Paquete Ica','Huacachina y Paracas',900,'3 días'),
('Paquete Puno','Lago Titicaca',1100,'4 días'),
('Paquete Tarapoto','Selva y cataratas',1300,'5 días');

-- RESERVAS (10)
INSERT INTO Reserva VALUES
(GETDATE(),'Confirmada',1500,1,1),
(GETDATE(),'Confirmada',1200,2,2),
(GETDATE(),'Pendiente',900,3,3),
(GETDATE(),'Confirmada',1100,4,4),
(GETDATE(),'Cancelada',1300,5,5),
(GETDATE(),'Confirmada',1500,6,1),
(GETDATE(),'Pendiente',1200,7,2),
(GETDATE(),'Confirmada',900,8,3),
(GETDATE(),'Confirmada',1100,9,4),
(GETDATE(),'Pendiente',1300,10,5);

-- VUELOS (10)
INSERT INTO Vuelo VALUES
('LATAM','LA101','Lima','Cusco','2025-07-10','08:00',600,1),
('SKY','SK202','Lima','Arequipa','2025-08-15','09:30',500,2),
('LATAM','LA303','Lima','Ica','2025-06-20','07:00',300,3),
('JETSMART','JS404','Lima','Puno','2025-09-01','06:30',400,4),
('LATAM','LA505','Lima','Tarapoto','2025-10-05','10:00',550,5),
('SKY','SK606','Cusco','Lima','2025-07-15','18:00',600,1),
('LATAM','LA707','Arequipa','Lima','2025-08-20','19:00',500,2),
('JETSMART','JS808','Ica','Lima','2025-06-25','20:00',300,3),
('LATAM','LA909','Puno','Lima','2025-09-06','17:30',400,4),
('SKY','SK010','Tarapoto','Lima','2025-10-10','16:00',550,5);

-- HOTELES (5)
INSERT INTO Hotel VALUES
('Hotel Andes',4,'Cusco Centro',900,1),
('Hotel Misti',3,'Arequipa Centro',700,2),
('Hotel Oasis',3,'Ica',600,3),
('Hotel Titicaca',4,'Puno',700,4),
('Hotel Selva',4,'Tarapoto',750,5);

-- PAGOS (8)
INSERT INTO Pago VALUES
(GETDATE(),1500,'Tarjeta',1),
(GETDATE(),1200,'Efectivo',2),
(GETDATE(),1100,'Transferencia',4),
(GETDATE(),1500,'Tarjeta',6),
(GETDATE(),900,'Tarjeta',8),
(GETDATE(),1100,'Efectivo',9),
(GETDATE(),1200,'Transferencia',7),
(GETDATE(),1300,'Tarjeta',5);

-- DETALLE PAGO (8)
INSERT INTO DetallePago VALUES
('B001-01','Boleta','BCP','OP1001','Pago completo',1),
('F001-02','Factura','BBVA','OP1002','Pago completo',2),
('B001-03','Boleta','Interbank','OP1003','Pago completo',3),
('F001-04','Factura','BCP','OP1004','Pago completo',4),
('B001-05','Boleta','BBVA','OP1005','Pago completo',5),
('F001-06','Factura','BCP','OP1006','Pago completo',6),
('B001-07','Boleta','Interbank','OP1007','Pago completo',7),
('F001-08','Factura','BBVA','OP1008','Pago completo',8);
