
NexShop Group S.A. -- Base de Datos
Fase 5: Consultas MySQL




- GRUPO A consultas 1 a 3: SELECT básico con comentario

-Consulta 1
 Muestra todos los registros de la tabla Empleados.
 Sirve para ver el listado completo del personal de NexShop.
SELECT * FROM Empleados;


-Consulta 2
 Muestra solo el nombre, apellidos y email de los clientes registrados.
 Sirve para tener un listado de contacto rápido sin datos sensibles.
SELECT Nombre, Apellidos, Email
FROM Clientes;


-Consulta 3
 Muestra solo los pedidos online con estado 'pendiente'.
 Sirve para que logística vea qué pedidos están aún sin procesar.
SELECT *
FROM Pedidos_Online
WHERE Estado = 'pendiente';


-GRUPO B consultas 4 a 8: LIKE, BETWEEN, JOIN, agregaciones


-Consulta 4
 Busca productos cuyo nombre contenga la palabra 'gaming' (LIKE con patrón).
 Sirve para filtrar el catálogo por palabra clave desde la tienda online.
SELECT ID_Producto, Nombre, PVP
FROM Productos
WHERE Nombre LIKE '%gaming%';


-Consulta 5
 Muestra los clientes cuyo nombre empiece por la letra 'A' (LIKE con inicial).
 Sirve para buscar clientes por inicial en atención al cliente.
SELECT ID_Cliente, Nombre, Apellidos, Email
FROM Clientes
WHERE Nombre LIKE 'A%';


-Consulta 6
 Muestra los pedidos realizados entre el 01/01/2025 y el 31/03/2025 (BETWEEN fechas).
 Sirve para revisar las ventas online del primer trimestre del año.
SELECT ID_Pedido, ID_Cliente, Fecha, Estado
FROM Pedidos_Online
WHERE Fecha BETWEEN '2025-01-01' AND '2025-03-31';


-Consulta 7
 Muestra los productos con precio entre 50 y 500 euros (BETWEEN numérico).
 Sirve para filtrar el catálogo por rango de precio.
SELECT ID_Producto, Nombre, PVP
FROM Productos
WHERE PVP BETWEEN 50 AND 500;


-Consulta 8
 Muestra el nombre del cliente junto con cada uno de sus pedidos (JOIN).
 También muestra clientes sin pedidos gracias al LEFT JOIN.
 Sirve para ver el historial completo de compras por cliente.
SELECT c.Nombre, c.Apellidos, p.ID_Pedido, p.Fecha, p.Estado
FROM Clientes c
LEFT JOIN Pedidos_Online p ON c.ID_Cliente = p.ID_Cliente
ORDER BY c.Apellidos ASC;



-GRUPO C consultas 9 a 14: ORDER BY, UPDATE, subconsultas, vistas

-Consulta 9
 Muestra todos los pedidos ordenados del más antiguo al más reciente (ORDER BY ASC).
 Sirve para revisar el historial de pedidos en orden cronológico.
SELECT ID_Pedido, ID_Cliente, Fecha, Estado
FROM Pedidos_Online
ORDER BY Fecha ASC;


-Consulta 10
 Muestra todos los productos ordenados de mayor a menor precio (ORDER BY DESC).
 Sirve para mostrar el catálogo con los artículos más caros primero.
SELECT ID_Producto, Nombre, PVP
FROM Productos
ORDER BY PVP DESC;


-Consulta 11
 Muestra los clientes ordenados alfabéticamente por nombre (ORDER BY texto).
 Sirve para mostrar el listado de clientes de la A a la Z.
SELECT ID_Cliente, Nombre, Apellidos, Email
FROM Clientes
ORDER BY Nombre ASC;


-Consulta 12
 Cambia el estado del pedido con ID 5 a 'cancelado' (UPDATE de un registro concreto).
 Sirve para que atención al cliente cancele un pedido específico.
UPDATE Pedidos_Online
SET Estado = 'cancelado'
WHERE ID_Pedido = 5;


-Consulta 13
 Actualiza el email corporativo del empleado con ID 4 (UPDATE con WHERE por identificador).
 Sirve para corregir o modificar datos de un empleado concreto.
UPDATE Empleados
SET Email_Corp = 'laura.pons@nexshop.es'
WHERE ID_Empleado = 4;


-Consulta 14
 Muestra el nombre del producto, el nombre del cliente y la cantidad comprada
 uniendo tres tablas: Clientes, Pedidos_Online y Lineas_Pedido_Online (JOIN múltiple).
 Sirve para ver qué productos ha comprado cada cliente y en qué cantidades.
SELECT c.Nombre AS Cliente, c.Apellidos, pr.Nombre AS Producto,
       lp.Cantidad, lp.Precio_Unit
FROM Clientes c
JOIN Pedidos_Online p  ON c.ID_Cliente  = p.ID_Cliente
JOIN Lineas_Pedido_Online lp ON p.ID_Pedido = lp.ID_Pedido
JOIN Productos pr ON lp.ID_Producto = pr.ID_Producto
ORDER BY c.Apellidos ASC;
