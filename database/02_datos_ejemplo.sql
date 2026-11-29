USE gastrolocal;

START TRANSACTION;

-- Categorías

INSERT INTO categorias (id, nombre, imagen) VALUES (1, 'Comida tradicional', 'imagenes/mole.jpg') ON DUPLICATE KEY UPDATE id=id;
INSERT INTO categorias (id, nombre, imagen) VALUES (2, 'Comida casera', 'imagenes/casera.jpg') ON DUPLICATE KEY UPDATE id=id;
INSERT INTO categorias (id, nombre, imagen) VALUES (3, 'Comida rápida', 'imagenes/hamburguesa.jpg') ON DUPLICATE KEY UPDATE id=id;
INSERT INTO categorias (id, nombre, imagen) VALUES (4, 'Cafeterías', 'imagenes/cafe.jpg') ON DUPLICATE KEY UPDATE id=id;
INSERT INTO categorias (id, nombre, imagen) VALUES (5, 'Postres', 'imagenes/pastel.jpg') ON DUPLICATE KEY UPDATE id=id;

-- Establecimientos

INSERT INTO establecimientos (id, nombre, tipo, descripcion, direccion, horario, whatsapp, imagen) VALUES (1, 'Cocina Doña María', 'Cocinas económicas', 'Comida casera y tradicional de la región.', 'Dirección de ejemplo · Tlaxiaco, Oaxaca', 'Lunes a sábado, 09:00–18:00', '', 'imagenes/fonda.jpg') ON DUPLICATE KEY UPDATE id=id;
INSERT INTO establecimientos (id, nombre, tipo, descripcion, direccion, horario, whatsapp, imagen) VALUES (2, 'Sabor Oaxaqueño', 'Restaurantes', 'Antojitos y comida rápida.', 'Dirección de ejemplo · Tlaxiaco, Oaxaca', 'Lunes a sábado, 09:00–18:00', '', 'imagenes/fonda.jpg') ON DUPLICATE KEY UPDATE id=id;
INSERT INTO establecimientos (id, nombre, tipo, descripcion, direccion, horario, whatsapp, imagen) VALUES (3, 'Cafetería Luna', 'Cafeterías', 'Café y postres.', 'Dirección de ejemplo · Tlaxiaco, Oaxaca', 'Lunes a sábado, 09:00–18:00', '', 'imagenes/cafeteria.jpg') ON DUPLICATE KEY UPDATE id=id;

-- Platillos

INSERT INTO platillos (id_platillo, nombre, descripcion, precio, imagen, id_categoria, id_establecimiento) VALUES (1, 'Mole con pollo', 'Mole acompañado de arroz y tortillas.', 85.00, 'imagenes/mole.jpg', 1, 1) ON DUPLICATE KEY UPDATE id_platillo=id_platillo;
INSERT INTO platillos (id_platillo, nombre, descripcion, precio, imagen, id_categoria, id_establecimiento) VALUES (2, 'Tlayuda', 'Tortilla crujiente con frijoles y queso.', 70.00, 'imagenes/tlayuda.jpg', 1, 2) ON DUPLICATE KEY UPDATE id_platillo=id_platillo;
INSERT INTO platillos (id_platillo, nombre, descripcion, precio, imagen, id_categoria, id_establecimiento) VALUES (3, 'Enchiladas', 'Tortillas con salsa y queso.', 65.00, 'imagenes/enchiladas.jpg', 2, 1) ON DUPLICATE KEY UPDATE id_platillo=id_platillo;
INSERT INTO platillos (id_platillo, nombre, descripcion, precio, imagen, id_categoria, id_establecimiento) VALUES (4, 'Tamales', 'Masa de maíz con relleno tradicional.', 25.00, 'imagenes/tamales.jpg', 1, 1) ON DUPLICATE KEY UPDATE id_platillo=id_platillo;
INSERT INTO platillos (id_platillo, nombre, descripcion, precio, imagen, id_categoria, id_establecimiento) VALUES (5, 'Tacos al pastor', 'Tacos con piña, cebolla y cilantro.', 18.00, 'imagenes/tacos.jpg', 3, 2) ON DUPLICATE KEY UPDATE id_platillo=id_platillo;
INSERT INTO platillos (id_platillo, nombre, descripcion, precio, imagen, id_categoria, id_establecimiento) VALUES (6, 'Hamburguesa', 'Hamburguesa con verduras y queso.', 80.00, 'imagenes/hamburguesa.jpg', 3, 2) ON DUPLICATE KEY UPDATE id_platillo=id_platillo;
INSERT INTO platillos (id_platillo, nombre, descripcion, precio, imagen, id_categoria, id_establecimiento) VALUES (7, 'Capuchino', 'Café con leche espumada.', 40.00, 'imagenes/cafe.jpg', 4, 3) ON DUPLICATE KEY UPDATE id_platillo=id_platillo;
INSERT INTO platillos (id_platillo, nombre, descripcion, precio, imagen, id_categoria, id_establecimiento) VALUES (8, 'Cheesecake', 'Pastel de queso con fresas.', 47.00, 'imagenes/pastel.jpg', 5, 3) ON DUPLICATE KEY UPDATE id_platillo=id_platillo;
INSERT INTO platillos (id_platillo, nombre, descripcion, precio, imagen, id_categoria, id_establecimiento) VALUES (9, 'Guisado casero', 'Guisado de verduras de temporada.', 75.00, 'imagenes/casera.jpg', 2, 1) ON DUPLICATE KEY UPDATE id_platillo=id_platillo;

-- Emprendimientos y platillos adicionales (datos ficticios).

INSERT INTO establecimientos (id, nombre, tipo, descripcion, direccion, horario, whatsapp, imagen) VALUES (4, 'Dulce Tentación', 'Emprendimientos', 'Postres artesanales preparados por encargo.', 'Dirección de ejemplo · Tlaxiaco, Oaxaca', 'Lunes a sábado, 10:00–18:00', '', 'imagenes/dulce_tentacion.jpg') ON DUPLICATE KEY UPDATE id=id;
INSERT INTO establecimientos (id, nombre, tipo, descripcion, direccion, horario, whatsapp, imagen) VALUES (5, 'Antojitos Artesanales', 'Emprendimientos', 'Antojitos mexicanos preparados al momento.', 'Dirección de ejemplo · Tlaxiaco, Oaxaca', 'Viernes a domingo, 12:00–20:00', '', 'imagenes/antojitos_artesanales.jpg') ON DUPLICATE KEY UPDATE id=id;
INSERT INTO establecimientos (id, nombre, tipo, descripcion, direccion, horario, whatsapp, imagen) VALUES (6, 'Delicias Caseras', 'Emprendimientos', 'Comida casera y postres preparados por encargo.', 'Dirección de ejemplo · Tlaxiaco, Oaxaca', 'Lunes a viernes, 09:00–17:00', '', 'imagenes/delicias_caseras.jpg') ON DUPLICATE KEY UPDATE id=id;

INSERT INTO platillos (id_platillo, nombre, descripcion, precio, imagen, id_categoria, id_establecimiento) VALUES (10, 'Brownie de chocolate', 'Brownie casero de chocolate.', 35.00, 'imagenes/brownie.jpg', 5, 4) ON DUPLICATE KEY UPDATE id_platillo=id_platillo;
INSERT INTO platillos (id_platillo, nombre, descripcion, precio, imagen, id_categoria, id_establecimiento) VALUES (11, 'Cheesecake de fresa', 'Pastel de queso con cobertura de fresa.', 55.00, 'imagenes/cheesecake_fresa.jpg', 5, 4) ON DUPLICATE KEY UPDATE id_platillo=id_platillo;
INSERT INTO platillos (id_platillo, nombre, descripcion, precio, imagen, id_categoria, id_establecimiento) VALUES (12, 'Galletas de chocolate', 'Galletas con chispas de chocolate.', 25.00, 'imagenes/galletas.jpg', 5, 4) ON DUPLICATE KEY UPDATE id_platillo=id_platillo;
INSERT INTO platillos (id_platillo, nombre, descripcion, precio, imagen, id_categoria, id_establecimiento) VALUES (13, 'Tacos dorados', 'Tacos crujientes con lechuga y queso.', 55.00, 'imagenes/tacos_dorados.jpg', 1, 5) ON DUPLICATE KEY UPDATE id_platillo=id_platillo;
INSERT INTO platillos (id_platillo, nombre, descripcion, precio, imagen, id_categoria, id_establecimiento) VALUES (14, 'Quesadillas', 'Tortillas rellenas de queso.', 40.00, 'imagenes/quesadillas.jpg', 1, 5) ON DUPLICATE KEY UPDATE id_platillo=id_platillo;
INSERT INTO platillos (id_platillo, nombre, descripcion, precio, imagen, id_categoria, id_establecimiento) VALUES (15, 'Caldo de pollo', 'Caldo con pollo y verduras.', 70.00, 'imagenes/caldo_pollo.jpg', 2, 6) ON DUPLICATE KEY UPDATE id_platillo=id_platillo;
INSERT INTO platillos (id_platillo, nombre, descripcion, precio, imagen, id_categoria, id_establecimiento) VALUES (16, 'Flan casero', 'Postre de vainilla con caramelo.', 35.00, 'imagenes/flan.jpg', 5, 6) ON DUPLICATE KEY UPDATE id_platillo=id_platillo;

COMMIT;