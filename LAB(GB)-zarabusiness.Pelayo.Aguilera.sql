USE zarabusiness;
-- Selecciona todos los clientes.
SELECT * FROM Clientes;

-- Selecciona todos los empleados.
SELECT * FROM Empleados;

-- Selecciona todas las tiendas.
SELECT * FROM Tiendas;

-- Selecciona todas las prendas de ropa.
SELECT * FROM Prendas;

-- Busca clientes cuyo nombre comience con la letra "L".
SELECT * FROM Clientes WHERE nombre_cliente LIKE 'L%';

-- Cuenta cuántos clientes hay en la base de datos.
SELECT COUNT(*) AS total_clientes FROM Clientes;

-- Selecciona las compras realizadas después del 1 de mayo de 2023.
SELECT * FROM Compras WHERE fecha_compra > '2023-05-01';

-- Actualiza el correo electrónico de un cliente específico.
UPDATE Clientes SET email_cliente = 'nuevo.email@email.com' WHERE id_cliente = 1;

-- Elimina un cliente por su ID.
DELETE FROM Clientes WHERE id_cliente = 3;

-- Selecciona las prendas de color Negro.
SELECT * FROM Prendas WHERE color = 'Negro';

-- Selecciona todas las tiendas que hay en Madrid.
SELECT * FROM Tiendas WHERE ciudad = 'Madrid';

-- Cuenta cuántas prendas tienen un precio mayor a 50.
SELECT COUNT(*) AS prendas_mayores_50 FROM Prendas WHERE precio > 50;

-- Selecciona los empleados que trabajan en la tienda con ID 1.
SELECT * FROM Empleados WHERE tienda_id = 1;

-- Busca clientes cuyo nombre contenga "Andrés".
SELECT * FROM Clientes WHERE nombre_cliente LIKE '%Andrés%';

-- Selecciona las compras realizadas por el cliente con ID 2.
SELECT * FROM Compras WHERE id_cliente = 2;

-- Elimina todas las compras cuyo monto sea menor a 30.
DELETE FROM Compras WHERE monto_total < 30;

-- Selecciona las prendas cuyo precio esté entre 20 y 40.
SELECT * FROM Prendas WHERE precio BETWEEN 20 AND 40;

-- Busca empleados cuyo nombre contenga la letra "a".
SELECT * FROM Empleados WHERE nombre_empleado LIKE '%a%';

-- Selecciona las 5 prendas más caras.
SELECT * FROM Prendas ORDER BY precio DESC LIMIT 5;

-- Selecciona las compras de un cliente con un monto superior a 75.
SELECT * FROM Compras WHERE id_cliente = 1 AND monto_total > 75;

-- Selecciona las prendas de talla M.
SELECT * FROM Prendas WHERE talla = 'M';

-- Actualiza la talla de una prenda específica por su ID.
UPDATE Prendas SET talla = 'L' WHERE id_prenda = 1;

-- Selecciona todos los empleados contratados después del 1 de enero de 2022.
SELECT * FROM Empleados WHERE fecha_contratacion > '2022-01-01';

-- Busca tiendas en "Barcelona".
SELECT * FROM Tiendas WHERE ciudad = 'Barcelona';

-- Elimina un empleado por su ID.
DELETE FROM Empleados WHERE id_empleado = 1;

-- Selecciona las compras que se realizaron antes del 1 de julio de 2023.
SELECT * FROM Compras WHERE fecha_compra < '2023-07-01';

-- Busca prendas cuyo nombre termine en "eta".
SELECT * FROM Prendas WHERE tipo_prenda LIKE '%eta';

-- Selecciona los clientes que no tengan un email registrado con "hotmail".
SELECT * FROM Clientes WHERE email_cliente NOT LIKE '%hotmail%';

-- Cuenta cuántas compras se realizaron en septiembre de 2023.
SELECT COUNT(*) AS compras_septiembre FROM Compras 
WHERE fecha_compra BETWEEN '2023-09-01' AND '2023-09-30';

-- Actualiza la dirección de una tienda por su ID.
UPDATE Tiendas SET direccion = 'Nueva Dirección 123' WHERE id_tienda = 1;

-- Selecciona las prendas que sean camisetas.
SELECT * FROM Prendas WHERE tipo_prenda = 'Camiseta';

-- Elimina todas las prendas cuyo precio sea menor a 20.
DELETE FROM Prendas WHERE precio < 20;

-- Selecciona todas las tiendas y ordénalas por ciudad.
SELECT * FROM Tiendas ORDER BY ciudad;

-- Selecciona los empleados que sean vendedores.
SELECT * FROM Empleados WHERE puesto = 'Vendedor';

-- Cuenta cuántas prendas son de color blanco.
SELECT COUNT(*) AS prendas_blancas FROM Prendas WHERE color = 'Blanco';

-- Selecciona los clientes que tengan nombres de más de 10 caracteres.
SELECT * FROM Clientes WHERE CHAR_LENGTH(nombre_cliente) > 10;

-- Busca compras cuyo monto total esté entre 50 y 100.
SELECT * FROM Compras WHERE monto_total BETWEEN 50 AND 100;

-- Selecciona las 3 compras más recientes.
SELECT * FROM Compras ORDER BY fecha_compra DESC LIMIT 3;

-- Busca cursos cuyo nombre contenga la palabra "Digital".
--no existe

-- Agrupa las prendas por color y cuenta cuántas hay de cada color.
SELECT color, COUNT(*) AS cantidad FROM Prendas GROUP BY color;

-- Añade dos tiendas más que existan en Madrid y no estén en la base de datos.
INSERT INTO Tiendas (nombre_tienda, direccion, ciudad, pais)
VALUES 
('Zara Serrano', 'Calle de Serrano, 45', 'Madrid', 'España'),
('Zara Castellana', 'Paseo de la Castellana, 100', 'Madrid', 'España');

-- El cliente Miguel Torres se ha hecho trans y ha pedido que le cambien el nombre a Micaela. Actualiza también su e-mail.
UPDATE Clientes 
SET nombre_cliente = 'Micaela Torres', email_cliente = 'micaela.torres@email.com' 
WHERE nombre_cliente = 'Miguel Torres';