USE MiTViajes2;
GO

/* =====================================================
   1. CONSULTAS SQL (ÁLGEBRA RELACIONAL)
   ===================================================== */

-- 1. Reservas con datos del cliente y paquete
SELECT 
    c.nombre,
    c.apellido,
    r.id_reserva,
    r.fecha_reserva,
    r.estado_reserva,
    pt.nombre_paquete,
    r.total_reserva
FROM Cliente c
JOIN Reserva r ON c.id_cliente = r.id_cliente
JOIN Paquete_Turistico pt ON r.id_paquete = pt.id_paquete;
GO

-- 2. Pagos realizados por cada reserva
SELECT 
    r.id_reserva,
    p.fecha_pago,
    p.monto,
    p.metodo_pago
FROM Reserva r
JOIN Pago p ON r.id_reserva = p.id_reserva;
GO

-- 3. Clientes con reservas confirmadas
SELECT DISTINCT
    c.nombre,
    c.apellido
FROM Cliente c
JOIN Reserva r ON c.id_cliente = r.id_cliente
WHERE r.estado_reserva = 'Confirmada';
GO

-- 4. Cantidad de reservas por paquete turístico
SELECT 
    pt.nombre_paquete,
    COUNT(r.id_reserva) AS total_reservas
FROM Paquete_Turistico pt
JOIN Reserva r ON pt.id_paquete = r.id_paquete
GROUP BY pt.nombre_paquete;
GO

-- 5. Vuelos asociados a cada paquete
SELECT 
    pt.nombre_paquete,
    v.aerolinea,
    v.origen,
    v.destino,
    v.fecha
FROM Paquete_Turistico pt
JOIN Vuelo v ON pt.id_paquete = v.id_paquete;
GO


/* =====================================================
   2. PROCEDIMIENTOS ALMACENADOS
   ===================================================== */

-- Procedimiento: registrar una reserva
CREATE PROCEDURE sp_RegistrarReserva
    @id_cliente INT,
    @id_paquete INT,
    @total DECIMAL(10,2)
AS
BEGIN
    INSERT INTO Reserva
    (fecha_reserva, estado_reserva, total_reserva, id_cliente, id_paquete)
    VALUES
    (GETDATE(), 'Pendiente', @total, @id_cliente, @id_paquete);
END;
GO

-- Procedimiento: registrar un pago
CREATE PROCEDURE sp_RegistrarPago
    @id_reserva INT,
    @monto DECIMAL(10,2),
    @metodo VARCHAR(50)
AS
BEGIN
    INSERT INTO Pago
    (fecha_pago, monto, metodo_pago, id_reserva)
    VALUES
    (GETDATE(), @monto, @metodo, @id_reserva);
END;
GO

-- Procedimiento: historial de pagos por reserva
CREATE PROCEDURE sp_HistorialPagos
    @id_reserva INT
AS
BEGIN
    SELECT 
        fecha_pago,
        monto,
        metodo_pago
    FROM Pago
    WHERE id_reserva = @id_reserva;
END;
GO


/* =====================================================
   3. TRIGGERS
   ===================================================== */

-- Trigger: evitar pagos mayores al total de la reserva
CREATE TRIGGER TR_ValidarMontoPago
ON Pago
AFTER INSERT
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN Reserva r ON i.id_reserva = r.id_reserva
        WHERE i.monto > r.total_reserva
    )
    BEGIN
        RAISERROR('El monto del pago no puede ser mayor al total de la reserva.', 16, 1);
        ROLLBACK TRANSACTION;
    END
END;
GO

SELECT id_reserva, total_reserva
FROM Reserva
WHERE id_reserva = 1;

INSERT INTO Pago (fecha_pago, monto, metodo_pago, id_reserva)
VALUES (GETDATE(), 2000, 'Tarjeta', 1);

SELECT * FROM Pago WHERE id_reserva = 1;

-- Trigger: actualizar estado de la reserva a Confirmada
CREATE TRIGGER TR_ActualizarEstadoReserva
ON Pago
AFTER INSERT
AS
BEGIN
    UPDATE r
    SET r.estado_reserva = 'Confirmada'
    FROM Reserva r
    JOIN (
        SELECT id_reserva, SUM(monto) AS total_pagado
        FROM Pago
        GROUP BY id_reserva
    ) p ON r.id_reserva = p.id_reserva
    WHERE p.total_pagado >= r.total_reserva;
END;
GO

SELECT id_reserva, estado_reserva, total_reserva
FROM Reserva
WHERE id_reserva = 2;

INSERT INTO Pago (fecha_pago, monto, metodo_pago, id_reserva)
VALUES (GETDATE(), 1200, 'Efectivo', 2);
