-- ============================================================
-- NexShop Group S.A. -- Base de Datos
-- Fase 4: Datos de prueba (INSERT)
-- Ejecutar DESPUÉS de schema.sql
-- Autor: Erik Mora
-- ============================================================

USE nexshop;

-- ============================================================
-- 1. SEDES
-- ============================================================
INSERT INTO Sedes (Nombre, Tipo, Ciudad, Direccion) VALUES
('Almacén Central Valencia',  'almacen_central', 'Valencia',  'Calle Industria 14'),
('Tienda Valencia',           'tienda',          'Valencia',  'Avenida del Puerto 22'),
('Tienda Madrid',             'tienda',          'Madrid',    'Gran Vía 45'),
('Tienda Barcelona',          'tienda',          'Barcelona', 'Passeig de Gràcia 88');

-- ============================================================
-- 2. EMPLEADOS
-- ============================================================
INSERT INTO Empleados (ID_Sede, Nombre, Apellidos, DNI, Email_Corp, Fec_Incorporacion) VALUES
(1, 'David',   'Cano Romero',      '11111111A', 'd.cano@nexshop.es',      '2015-03-01'),
(1, 'Ana',     'Ferrer Molina',    '22222222B', 'a.ferrer@nexshop.es',    '2015-03-01'),
(1, 'Sergio',  'Blanco Torres',    '33333333C', 's.blanco@nexshop.es',    '2016-06-15'),
(2, 'Laura',   'Pons Vidal',       '44444444D', 'l.pons@nexshop.es',      '2017-01-10'),
(2, 'Carlos',  'Ruiz Navarro',     '55555555E', 'c.ruiz@nexshop.es',      '2018-04-20'),
(3, 'Marta',   'Gil Serrano',      '66666666F', 'm.gil@nexshop.es',       '2019-09-05'),
(3, 'Jorge',   'Sanz Herrera',     '77777777G', 'j.sanz@nexshop.es',      '2020-02-14'),
(4, 'Lucía',   'Mora Castillo',    '88888888H', 'lu.mora@nexshop.es',     '2021-07-01'),
(4, 'Pablo',   'Díaz Fernández',   '99999999I', 'p.diaz@nexshop.es',      '2022-11-03'),
(1, 'Elena',   'Rubio Martínez',   '10101010J', 'e.rubio@nexshop.es',     '2023-01-15');

-- ============================================================
-- 3. CLIENTES
-- ============================================================
INSERT INTO Clientes (Nombre, Apellidos, Email, Contrasena, Fec_Nacimiento) VALUES
('Alejandro', 'García López',    'agarcia@email.com',   'hash1', '1990-05-12'),
('Beatriz',   'Martínez Ruiz',   'bmartinez@email.com', 'hash2', '1985-11-23'),
('Carlos',    'Pérez Sánchez',   'cperez@email.com',    'hash3', '1993-07-04'),
('Diana',     'Torres Vega',     'dtorres@email.com',   'hash4', '1988-03-30'),
('Ernesto',   'Flores Jiménez',  'eflores@email.com',   'hash5', '1995-09-18'),
('Fátima',    'Navarro Moreno',  'fnavarro@email.com',  'hash6', '1992-12-01'),
('Gabriel',   'Ortega Delgado',  'gortega@email.com',   'hash7', '1987-06-25'),
('Helena',    'Castro Romero',   'hcastro@email.com',   'hash8', '1998-02-14'),
('Iván',      'Medina Llorente', 'imedina@email.com',   'hash9', '1991-08-08'),
('Julia',     'Vidal Pardo',     'jvidal@email.com',    'hash10','2000-04-19');

-- ============================================================
-- 4. DIRECCIONES
-- ============================================================
INSERT INTO Direcciones (ID_Cliente, Tipo, Calle, Numero, Piso, Codigo_Postal, Ciudad, Pais) VALUES
(1, 'domicilio', 'Calle Mayor',        '10', '2A', '28001', 'Madrid',    'España'),
(1, 'trabajo',   'Avenida Castellana', '200','3B', '28046', 'Madrid',    'España'),
(2, 'domicilio', 'Carrer de Provença', '88', NULL, '08029', 'Barcelona', 'España'),
(3, 'domicilio', 'Calle Colón',        '5',  '1C', '46004', 'Valencia',  'España'),
(4, 'domicilio', 'Calle Sierpes',      '33', NULL, '41004', 'Sevilla',   'España'),
(5, 'domicilio', 'Gran Vía',           '12', '4D', '48001', 'Bilbao',    'España'),
(6, 'domicilio', 'Calle Larios',       '7',  NULL, '29005', 'Málaga',    'España'),
(7, 'domicilio', 'Rúa do Franco',      '3',  '1A', '15705', 'Santiago',  'España'),
(8, 'domicilio', 'Calle Triana',       '21', '2B', '35002', 'Las Palmas','España'),
(9, 'domicilio', 'Avenida Diagonal',   '450',NULL, '08037', 'Barcelona', 'España'),
(10,'domicilio', 'Calle Real',         '99', '3C', '11001', 'Cádiz',     'España');

-- ============================================================
-- 5. CATEGORIAS
-- ============================================================
INSERT INTO Categorias (Nombre, Descripcion) VALUES
('Informática',    'Equipos y accesorios informáticos'),
('Telefonía',      'Smartphones y accesorios'),
('Audio',          'Auriculares, altavoces y equipos de sonido'),
('Fotografía',     'Cámaras y accesorios fotográficos'),
('Videojuegos',    'Consolas, juegos y accesorios');

-- ============================================================
-- 6. SUBCATEGORIAS
-- ============================================================
INSERT INTO Subcategorias (ID_Categoria, Nombre) VALUES
(1, 'Portátiles Gaming'),
(1, 'Portátiles Oficina'),
(1, 'Portátiles Ultraligeros'),
(1, 'Ratones y Teclados'),
(2, 'Smartphones Android'),
(2, 'Smartphones iOS'),
(2, 'Fundas y Protectores'),
(3, 'Auriculares Gaming'),
(3, 'Auriculares Bluetooth'),
(4, 'Cámaras Réflex'),
(5, 'Consolas'),
(5, 'Mandos y Accesorios');

-- ============================================================
-- 7. PRODUCTOS
-- ============================================================
INSERT INTO Productos (ID_Subcat, Nombre, PVP, Descripcion) VALUES
(1,  'ASUS ROG Strix G16',          1299.99, 'Portátil gaming 16" RTX 4060'),
(2,  'Lenovo ThinkPad E14',          799.00, 'Portátil oficina 14" i5'),
(3,  'LG Gram 14',                   999.00, 'Ultraligero 14" menos de 1kg'),
(4,  'Logitech MX Keys',             109.00, 'Teclado inalámbrico premium'),
(4,  'Razer DeathAdder V3',           79.99, 'Ratón gaming ergonómico'),
(5,  'Samsung Galaxy S24',           849.00, 'Smartphone Android 6.1"'),
(6,  'Apple iPhone 15',             1099.00, 'Smartphone iOS 6.1"'),
(7,  'Spigen Funda Galaxy S24',       14.99, 'Funda protectora transparente'),
(8,  'HyperX Cloud III',              99.00, 'Auriculares gaming con micrófono'),
(9,  'Sony WH-1000XM5',             349.00, 'Auriculares Bluetooth cancelación ruido'),
(10, 'Canon EOS R50',               799.00, 'Cámara sin espejo APS-C'),
(11, 'PlayStation 5 Slim',          449.99, 'Consola Sony PS5 edición Slim'),
(12, 'Mando DualSense PS5',          69.99, 'Mando inalámbrico PS5');

-- ============================================================
-- 8. HISTORIAL DE PRECIOS
-- ============================================================
INSERT INTO Historial_Precios (ID_Producto, Precio, Fec_Inicio, Fec_Fin) VALUES
(1,  1399.99, '2024-01-01', '2024-06-30'),
(1,  1299.99, '2024-07-01', NULL),
(2,   849.00, '2024-01-01', '2024-09-30'),
(2,   799.00, '2024-10-01', NULL),
(6,   899.00, '2024-01-01', '2024-08-31'),
(6,   849.00, '2024-09-01', NULL),
(7,  1199.00, '2024-01-01', '2024-10-31'),
(7,  1099.00, '2024-11-01', NULL),
(10,  349.00, '2024-01-01', NULL),
(12,  499.99, '2024-01-01', '2024-11-30'),
(12,  449.99, '2024-12-01', NULL);

-- ============================================================
-- 9. PROMOCIONES
-- ============================================================
INSERT INTO Promociones (Nombre, Descuento_Pct, Fec_Inicio, Fec_Fin) VALUES
('Black Friday 2024',      20.00, '2024-11-29', '2024-12-01'),
('Rebajas de Enero 2025',  15.00, '2025-01-07', '2025-01-31'),
('Promo Gaming Verano',    10.00, '2024-07-01', '2024-08-31'),
('Vuelta al Cole',          8.00, '2024-09-01', '2024-09-30');

-- ============================================================
-- 10. PROMO_PRODUCTO
-- ============================================================
INSERT INTO Promo_Producto (ID_Promo, ID_Producto) VALUES
(1, 1), (1, 2), (1, 9), (1, 10), (1, 12),
(2, 2), (2, 3), (2, 4), (2, 6),
(3, 1), (3, 5), (3, 9),
(4, 2), (4, 4);

-- ============================================================
-- 11. PROVEEDORES
-- ============================================================
INSERT INTO Proveedores (Nombre, Telefono, Email, ID_Emp_Resp) VALUES
('TechDistrib S.L.',    '961234567', 'contacto@techdistrib.com', 1),
('IberiaTech S.A.',     '911234567', 'ventas@iberiatech.es',     2),
('GlobalParts S.L.',    '932345678', 'info@globalparts.com',     1),
('Electrolog S.A.',     '946789012', 'pedidos@electrolog.es',    3);

-- ============================================================
-- 12. SUMINISTRO_HISTORICO
-- ============================================================
INSERT INTO Suministro_Historico (ID_Proveedor, ID_Producto, Precio_Coste, Plazo_Entrega, Fecha) VALUES
(1, 1,  950.00, 7,  '2024-01-15'),
(1, 2,  520.00, 5,  '2024-01-15'),
(2, 6,  600.00, 10, '2024-02-01'),
(2, 7,  780.00, 10, '2024-02-01'),
(3, 9,  200.00, 8,  '2024-03-10'),
(3, 10, 220.00, 6,  '2024-03-10'),
(4, 12, 310.00, 14, '2024-04-01'),
(1, 1,  920.00, 6,  '2024-09-01'),
(2, 6,  580.00, 9,  '2024-09-15');

-- ============================================================
-- 13. PEDIDOS ONLINE
-- ============================================================
INSERT INTO Pedidos_Online (ID_Cliente, ID_Dir_Entrega, Fecha, Estado, Descuento_Pts) VALUES
(1,  1,  '2024-11-30 10:15:00', 'entregado', NULL),
(2,  3,  '2024-12-02 14:30:00', 'entregado', 5.00),
(3,  4,  '2025-01-10 09:00:00', 'entregado', NULL),
(4,  5,  '2025-01-15 16:45:00', 'enviado',   NULL),
(5,  6,  '2025-01-20 11:30:00', 'pendiente', NULL),
(1,  2,  '2025-02-01 08:00:00', 'entregado', 10.00),
(6,  7,  '2025-02-10 13:20:00', 'enviado',   NULL),
(7,  8,  '2025-03-01 17:00:00', 'entregado', NULL),
(8,  9,  '2025-03-15 12:10:00', 'cancelado', NULL),
(9,  10, '2025-04-01 10:00:00', 'pendiente', NULL);

-- ============================================================
-- 14. LINEAS_PEDIDO_ONLINE
-- ============================================================
INSERT INTO Lineas_Pedido_Online (ID_Pedido, ID_Producto, Cantidad, Precio_Unit) VALUES
(1,  1,  1, 1299.99),
(1,  4,  1,  109.00),
(2,  6,  1,  849.00),
(2,  8,  2,   14.99),
(3,  2,  1,  799.00),
(3,  5,  1,   79.99),
(4,  10, 1,  349.00),
(5,  12, 1,  449.99),
(5,  13, 2,   69.99),
(6,  7,  1, 1099.00),
(7,  9,  1,   99.00),
(8,  3,  1,  999.00),
(9,  11, 1,  799.00),
(10, 1,  1, 1299.99);

-- ============================================================
-- 15. ENVIOS
-- ============================================================
INSERT INTO Envios (ID_Pedido, ID_Sede_Almacen, Num_Seguimiento, Transportista, Fec_Est_Entrega) VALUES
(1, 1, 'SEUR-00123', 'SEUR',    '2024-12-03'),
(2, 1, 'MRWC-00456', 'MRW',     '2024-12-05'),
(3, 1, 'SEUR-00789', 'SEUR',    '2025-01-13'),
(4, 3, 'GLSM-00111', 'GLS',     '2025-01-18'),
(6, 1, 'SEUR-00222', 'SEUR',    '2025-02-04'),
(7, 4, 'MRWC-00333', 'MRW',     '2025-02-13'),
(8, 1, 'SEUR-00444', 'SEUR',    '2025-03-04');

-- ============================================================
-- 16. TICKETS DE INCIDENCIA
-- ============================================================
INSERT INTO Tickets_Incidencia
    (ID_Cliente, ID_Agente, ID_Pedido, Asunto, Descripcion, Estado, Fec_Apertura, Fec_Cierre, Nota_Resolucion) VALUES
(1, 4, 1,    'Producto dañado al llegar',
             'El portátil llegó con la pantalla rota.',
             'resuelto', '2024-12-04 09:00:00', '2024-12-06 11:00:00',
             'Se inició devolución y reenvío del producto.'),
(2, 4, NULL, 'Consulta sobre garantía',
             'Pregunta general sobre la política de garantías.',
             'resuelto', '2024-12-10 10:30:00', '2024-12-10 11:00:00',
             'Se informó al cliente de la política de 2 años.'),
(3, 4, 3,    'Retraso en la entrega',
             'El pedido lleva 5 días sin actualización de seguimiento.',
             'en_gestion', '2025-01-14 16:00:00', NULL, NULL),
(5, 4, 5,    'Quiero cancelar el pedido',
             'El cliente quiere cancelar antes del envío.',
             'abierto',    '2025-01-21 08:45:00', NULL, NULL),
(8, 4, 9,    'Pedido cancelado sin aviso',
             'El cliente no recibió notificación de la cancelación.',
             'resuelto', '2025-03-16 10:00:00', '2025-03-17 09:00:00',
             'Se comunicó el motivo y se ofreció cupón de descuento.');

-- ============================================================
-- 17. VENTAS PRESENCIALES
-- ============================================================
INSERT INTO Ventas_Presenciales (ID_Sede, ID_Empleado, ID_Cliente, Fecha) VALUES
(2, 5, 1,    '2024-10-05 11:00:00'),
(2, 5, NULL, '2024-10-12 17:30:00'),
(3, 6, 3,    '2024-11-20 12:15:00'),
(3, 7, NULL, '2024-12-03 10:00:00'),
(4, 8, 4,    '2025-01-08 16:00:00'),
(4, 9, NULL, '2025-02-14 13:45:00'),
(2, 5, 2,    '2025-03-01 10:30:00');

-- ============================================================
-- 18. LINEAS_VENTA
-- ============================================================
INSERT INTO Lineas_Venta (ID_Venta, ID_Producto, Cantidad, Precio_Unit) VALUES
(1, 4,  1,  109.00),
(1, 5,  1,   79.99),
(2, 8,  3,   14.99),
(3, 9,  1,   99.00),
(3, 13, 1,   69.99),
(4, 6,  1,  849.00),
(5, 12, 1,  449.99),
(6, 4,  2,  109.00),
(7, 10, 1,  349.00);

-- ============================================================
-- 19. DEVOLUCIONES PRESENCIALES
-- ============================================================
INSERT INTO Devoluciones_Pres (ID_Venta, ID_Empleado, Fecha, Motivo) VALUES
(2, 5, '2024-10-15 10:00:00', 'El cliente cambió de opinión.'),
(3, 6, '2024-11-25 12:00:00', 'Producto defectuoso, se cambia por otro.');

-- ============================================================
-- 20. STOCK POR UBICACION
-- ============================================================
INSERT INTO Stock_Ubicacion (ID_Sede, ID_Producto, Cantidad) VALUES
-- Almacén central
(1,  1, 25), (1,  2, 40), (1,  3, 15), (1,  4, 60),
(1,  5, 50), (1,  6, 30), (1,  7, 20), (1,  8, 100),
(1,  9, 35), (1, 10, 22), (1, 11, 18), (1, 12, 45), (1, 13, 55),
-- Tienda Valencia
(2,  1,  5), (2,  4, 10), (2,  6,  8), (2,  9,  6),
(2, 12,  4), (2, 13, 10),
-- Tienda Madrid
(3,  2,  7), (3,  5, 12), (3,  7,  5), (3,  9,  4),
(3, 10,  3), (3, 11,  2),
-- Tienda Barcelona
(4,  1,  3), (4,  3,  6), (4,  6,  9), (4, 10,  5),
(4, 12,  3), (4, 13,  8);

-- ============================================================
-- 21. TRANSFERENCIAS DE STOCK
-- ============================================================
INSERT INTO Transferencias_Stock
    (ID_Sede_Origen, ID_Sede_Destino, ID_Producto, ID_Emp_Autor, Cantidad, Fecha) VALUES
(1, 2,  6, 1, 5,  '2025-01-10 08:00:00'),
(1, 3,  9, 1, 3,  '2025-01-15 09:30:00'),
(1, 4,  1, 2, 2,  '2025-02-01 10:00:00'),
(3, 2,  7, 6, 2,  '2025-02-20 11:00:00');

-- ============================================================
-- 22. VALORACIONES
-- ============================================================
INSERT INTO Valoraciones (ID_Cliente, ID_Producto, Puntuacion, Comentario, Verificada, Fecha) VALUES
(1,  1, 5, 'Excelente portátil, muy potente para gaming.',         1, '2024-12-10 12:00:00'),
(1,  4, 4, 'Muy buen teclado, aunque algo caro.',                  1, '2024-12-11 09:00:00'),
(2,  6, 5, 'El mejor smartphone que he tenido.',                   1, '2024-12-08 18:00:00'),
(3,  2, 4, 'Buena relación calidad-precio para la oficina.',       1, '2025-01-20 10:00:00'),
(3,  5, 3, 'Correcto pero esperaba más precisión.',                1, '2025-01-20 10:30:00'),
(4,  9, 5, 'Auriculares increíbles, sonido y cancelación top.',    0, '2025-01-02 15:00:00'),
(6,  9, 4, 'Muy buenos pero la batería podría durar más.',         1, '2025-02-15 11:00:00'),
(7,  3, 5, 'Ultraligero de verdad, perfecto para viajar.',         1, '2025-03-10 16:00:00'),
(9,  1, 4, 'Gran rendimiento, pero calienta bastante.',            0, '2025-04-05 08:00:00'),
(10, 6, 3, 'Bien pero el precio es demasiado elevado.',            0, '2024-11-01 20:00:00');

-- ============================================================
-- 23. PUNTOS DE FIDELIZACION
-- ============================================================
INSERT INTO Puntos_Fidelizacion (ID_Cliente, ID_Pedido, Puntos, Tipo, Fecha) VALUES
(1, 1,  14089, 'ganado',   '2024-11-30 10:15:00'),
(2, 2,   8639, 'ganado',   '2024-12-02 14:30:00'),
(2, NULL, -500,'canjeado', '2024-12-02 14:30:00'),
(3, 3,   8789, 'ganado',   '2025-01-10 09:00:00'),
(4, 4,   3490, 'ganado',   '2025-01-15 16:45:00'),
(5, 5,   5899, 'ganado',   '2025-01-20 11:30:00'),
(1, 6,  10990, 'ganado',   '2025-02-01 08:00:00'),
(1, NULL,-1000,'canjeado', '2025-02-01 08:00:00'),
(6, 7,    990, 'ganado',   '2025-02-10 13:20:00'),
(7, 8,   9990, 'ganado',   '2025-03-01 17:00:00');
