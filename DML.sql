DELIMITER $$
CREATE PROCEDURE insertData()
BEGIN 
	INSERT INTO Feria (id_feria, ciudad, total_pabellones, fecha_inicio, fecha_fin)
	VALUES (1, 'Bogotá', 5, '2025-08-28', '2025-08-28');

	INSERT INTO Entidad (id_ent, nombre, cont_stands, particular) VALUES
	(1, 'TechCorp', 2, FALSE),
	(2, 'Innovar S.A.', 1, TRUE),
	(3, 'FutureTech', 3, FALSE),
	(4, 'SoftSolutions', 2, TRUE),
	(5, 'GreenRobotics', 1, FALSE),
	(6, 'DataVision', 2, TRUE),
	(7, 'AI Systems', 1, FALSE),
	(8, 'NextGen Hardware', 1, FALSE),
	(9, 'QuantumLabs', 2, TRUE),
	(10, 'CyberWorld', 1, FALSE);

	INSERT INTO Pabellon (id_pab, cupo_max, tematica, id_feria) VALUES
	(1, 50, 'Robótica', 1),
	(2, 40, 'Inteligencia Artificial', 1),
	(3, 35, 'Realidad Virtual', 1),
	(4, 60, 'Ciberseguridad', 1),
	(5, 30, 'Blockchain', 1),
	(6, 25, 'Internet de las Cosas', 1),
	(7, 45, 'Big Data', 1),
	(8, 55, 'Energía Renovable', 1),
	(9, 20, 'Nanotecnología', 1),
	(10, 70, 'Automatización Industrial', 1);

	INSERT INTO Stand (id_stand, id_pab, id_ent) VALUES
	(1, 1, 1),
	(2, 2, 2),
	(3, 3, 3),
	(4, 4, 4),
	(5, 5, 5),
	(6, 6, 6),
	(7, 7, 7),
	(8, 8, 8),
	(9, 9, 9),
	(10, 10, 10);

	INSERT INTO Producto (id_prod, id_stand, tipo, nombre) VALUES
	(1, 1, 'Robot', 'RoboHelper'),
	(2, 2, 'Software', 'AI Manager'),
	(3, 3, 'VR', 'Immersion Pro'),
	(4, 4, 'Firewall', 'SecureNet'),
	(5, 5, 'Blockchain', 'CryptoTrack'),
	(6, 6, 'IoT', 'SmartHome Hub'),
	(7, 7, 'Big Data', 'DataAnalyzer'),
	(8, 8, 'Energía', 'SolarMax'),
	(9, 9, 'Nano', 'NanoHeal'),
	(10, 10, 'Automatización', 'AutoBot 3000');

	INSERT INTO Responsable (id_resp, id_prod, nombre) VALUES
	(1, 1, 'Carlos Pérez'),
	(2, 2, 'Ana Gómez'),
	(3, 3, 'Luis Torres'),
	(4, 4, 'María Ruiz'),
	(5, 5, 'José Ramírez'),
	(6, 6, 'Paula Díaz'),
	(7, 7, 'Ricardo Soto'),
	(8, 8, 'Laura Moreno'),
	(9, 9, 'Andrés Gil'),
	(10, 10, 'Natalia Herrera');

	INSERT INTO Visitantes (id_us, nombre, apellido, DNI, tipo_entrada) VALUES
	(1, 'Juan', 'Martínez', '12345678', 'VIP'),
	(2, 'Laura', 'Sánchez', '87654321', 'General'),
	(3, 'Pedro', 'García', '11223344', 'VIP'),
	(4, 'Mariana', 'López', '44332211', 'General'),
	(5, 'Sofía', 'Ramos', '55667788', 'VIP'),
	(6, 'Camilo', 'Cortés', '99887766', 'General'),
	(7, 'Andrea', 'Méndez', '22334455', 'VIP'),
	(8, 'Felipe', 'Reyes', '66778899', 'General'),
	(9, 'Valentina', 'Ortiz', '33445566', 'VIP'),
	(10, 'Diego', 'Castro', '44556677', 'General');

	INSERT INTO Charla (id_char, enfoque_principal, patrocinio, id_ent) VALUES
	(1, 'Avances en Robótica', 'TechCorp', 1),
	(2, 'El futuro de la IA', 'Innovar S.A.', 2),
	(3, 'Realidad Virtual y Educación', 'FutureTech', 3),
	(4, 'Protección de datos', 'SoftSolutions', 4),
	(5, 'Blockchain y Finanzas', 'GreenRobotics', 5),
	(6, 'IoT en el hogar', 'DataVision', 6),
	(7, 'Big Data en salud', 'AI Systems', 7),
	(8, 'Energía solar', 'NextGen Hardware', 8),
	(9, 'Nanotecnología médica', 'QuantumLabs', 9),
	(10, 'Automatización en fábricas', 'CyberWorld', 10);

	INSERT INTO Demostracion (id_dem, patrocinio, id_ent) VALUES
	(1, 'TechCorp', 1),
	(2, 'Innovar S.A.', 2),
	(3, 'FutureTech', 3),
	(4, 'SoftSolutions', 4),
	(5, 'GreenRobotics', 5),
	(6, 'DataVision', 6),
	(7, 'AI Systems', 7),
	(8, 'NextGen Hardware', 8),
	(9, 'QuantumLabs', 9),
	(10, 'CyberWorld', 10);

	INSERT INTO Asistencia (id_asist, id_char, id_dem, id_us) VALUES
	(1, 1, NULL, 1),
	(2, 2, NULL, 2),
	(3, 3, NULL, 3),
	(4, 4, NULL, 4),
	(5, 5, NULL, 5),
	(6, NULL, 6, 6),
	(7, NULL, 7, 7),
	(8, NULL, 8, 8),
	(9, NULL, 9, 9),
	(10, NULL, 10, 10);
END$$