CREATE DATABASE IF NOT EXISTS tienda;
USE tienda;

CREATE TABLE IF NOT EXISTS productos (
    id INT NOT NULL AUTO_INCREMENT,  
    nombre VARCHAR(100) NOT NULL,                
    precio DECIMAL(10, 2) NOT NULL,                 
    stock INT NOT NULL DEFAULT 0,      
    PRIMARY KEY (id)
);
-- Creacion de proedimientos 

-- 1. procedimiento de insercion de nombre, precio y stock
DELIMITER //

CREATE PROCEDURE insertar_producto (
    IN p_nombre VARCHAR(100),
    IN p_precio DECIMAL(10, 2),
    IN p_stock  INT
)
BEGIN
    INSERT INTO productos (nombre, precio, stock)
    VALUES (p_nombre, p_precio, p_stock);
END //

DELIMITER ;*/

-- Ejemplo de ejecución
CALL insertar_producto('Mouse inalámbrico', 45000.00, 20);
CALL insertar_producto('Teclado mecánico', 180000.00, 5);
CALL insertar_producto('Monitor 24 pulgadas', 650000.00, 3);
CALL insertar_producto('Cable HDMI', 15000.00, 50);

-- 2. procedimiento para actualizar precio de un producto por id

DELIMITER //

CREATE PROCEDURE  actualizar_precio (
    IN p_id INT,
    IN p_nuevo_precio DECIMAL(10, 2)
)
BEGIN
    UPDATE productos
    SET precio = p_nuevo_precio
    WHERE id = p_id;
END //

DELIMITER ;

-- Ejemplo de ejecución: cambia el precio del producto con id 1
CALL actualizar_precio(1, 49900.00);

-- 3. procedimiento para listar productos con stock por debajo de un valor
DELIMITER //

CREATE PROCEDURE productos_stock_bajo (
    IN p_stock_minimo INT
)
BEGIN
    SELECT id, nombre, precio, stock
    FROM productos
    WHERE stock < p_stock_minimo
    ORDER BY stock ASC;
END //

DELIMITER ;

-- Ejemplo de ejecución: productos con menos de 10 unidades
CALL productos_stock_bajo(10);






