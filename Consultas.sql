DELIMITER $$
CREATE PROCEDURE consultasFeria()
BEGIN 
	SELECT p.tematica AS pabellon, 
       p.cupo_max AS capacidad_maxima,
       COUNT(s.id_stand) AS stands_ocupados
	FROM Pabellon p
	LEFT JOIN Stand s ON p.id_pab = s.id_pab
	GROUP BY p.tematica, p.cupo_max
	ORDER BY stands_ocupados DESC;

	SELECT e.nombre AS entidad, COUNT(c.id_char) AS total_charlas
	FROM Entidad e
	LEFT JOIN Charla c ON e.id_ent = c.id_ent
	GROUP BY e.nombre
	ORDER BY total_charlas DESC;

	SELECT v.nombre, v.apellido, 
		   COALESCE(c.enfoque_principal, d.patrocinio) AS actividad
	FROM Asistencia a
	JOIN Visitantes v ON a.id_us = v.id_us
	LEFT JOIN Charla c ON a.id_char = c.id_char
	LEFT JOIN Demostracion d ON a.id_dem = d.id_dem
	ORDER BY v.nombre;

END$$
