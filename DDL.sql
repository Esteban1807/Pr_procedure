DELIMITER $$
CREATE PROCEDURE createTables()
BEGIN 
	DROP TABLE IF EXISTS Entrada;
    DROP TABLE IF EXISTS Stand;
    DROP TABLE IF EXISTS Empresa;
    DROP TABLE IF EXISTS Producto;
    DROP TABLE IF EXISTS Responsable;
    DROP TABLE IF EXISTS Pabellon;
    DROP TABLE IF EXISTS Feria;
	CREATE TABLE Feria (
		id_feria     INT PRIMARY KEY,
		ciudad       VARCHAR(100),
		total_pabellones INT,
		fecha_inicio DATE,
		fecha_fin    DATE
	);
	CREATE TABLE Entidad (
		id_ent       INT PRIMARY KEY,
		nombre       VARCHAR(100),
		cont_stands  INT,
		particular   BOOLEAN
	);
	CREATE TABLE Pabellon (
		id_pab   INT PRIMARY KEY,
		cupo_max INT,
		tematica VARCHAR(100),
		id_feria INT,
		FOREIGN KEY (id_feria) REFERENCES Feria(id_feria)
	);
	CREATE TABLE Stand (
		id_stand INT PRIMARY KEY,
		id_pab   INT,
		id_ent   INT,
		FOREIGN KEY (id_pab) REFERENCES Pabellon(id_pab),
		FOREIGN KEY (id_ent) REFERENCES Entidad(id_ent)
	);
	CREATE TABLE Producto (
		id_prod  INT PRIMARY KEY,
		id_stand INT,
		tipo     VARCHAR(50),
		nombre   VARCHAR(100),
		FOREIGN KEY (id_stand) REFERENCES Stand(id_stand)
	);
	CREATE TABLE Responsable (
		id_resp INT PRIMARY KEY,
		id_prod INT,
		nombre  VARCHAR(100),
		FOREIGN KEY (id_prod) REFERENCES Producto(id_prod)
	);
	CREATE TABLE Visitantes (
		id_us     INT PRIMARY KEY,
		nombre    VARCHAR(100),
		apellido  VARCHAR(100),
		DNI       VARCHAR(20),
		tipo_entrada VARCHAR(50)
	);
	CREATE TABLE Charla (
		id_char    INT PRIMARY KEY,
		enfoque_principal VARCHAR(200),
		patrocinio VARCHAR(100),
		id_ent     INT,
		FOREIGN KEY (id_ent) REFERENCES Entidad(id_ent)
	);
	CREATE TABLE Demostracion (
		id_dem    INT PRIMARY KEY,
		patrocinio VARCHAR(100),
		id_ent    INT,
		FOREIGN KEY (id_ent) REFERENCES Entidad(id_ent)
	);
	CREATE TABLE Asistencia (
		id_asist INT PRIMARY KEY,
		id_char  INT,
		id_dem   INT,
		id_us    INT,
		FOREIGN KEY (id_char) REFERENCES Charla(id_char),
		FOREIGN KEY (id_dem) REFERENCES Demostracion(id_dem),
		FOREIGN KEY (id_us) REFERENCES Visitantes(id_us)
	);
END$$