CREATE DATABASE Colegio;
GO
USE Colegio;
GO

CREATE TABLE estudiantes (
  id INT IDENTITY(1,1) PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  correo VARCHAR (100) NOT NULL,
  curso VARCHAR (100) NOT NULL
);
GO

CREATE TABLE materias (
  id INT IDENTITY(1,1) PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL
);
GO

CREATE TABLE notas (
  id INT IDENTITY(1,1) PRIMARY KEY,
  id_estudiante INT NOT NULL,
  id_materia INT NOT NULL,
  n1 DECIMAL(5,2) NOT NULL,
  n2 DECIMAL(5,2) NOT NULL,
  n3 DECIMAL(5,2) NOT NULL,
  CONSTRAINT FK_notas_estudiantes FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id),
  CONSTRAINT FK_notas_materias FOREIGN KEY (id_materia) REFERENCES materias(id)
);
GO

CREATE TABLE notas_individuales (
  id INT IDENTITY(1,1) PRIMARY KEY,
  id_estudiante INT NOT NULL,
  id_materia INT NOT NULL,
  nota DECIMAL(5,2) NOT NULL,
  CONSTRAINT FK_notasind_estudiantes FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id),
  CONSTRAINT FK_notasind_materias FOREIGN KEY (id_materia) REFERENCES materias(id)
);
GO

USE master;
GO
ALTER DATABASE Colegio SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
GO
DROP DATABASE Colegio;
GO

insert into dbo.estudiantes (nombre,correo,curso) 
values ('Ana','ana123@gmail.com','3'),('Pedro','pedro456@gmail.com','4'),('Jimena','jime987@gmail.com','2'),('laura','lau678908765@gmail.com','7');

select * from estudiantes;

insert into materias (nombre) 
values ('Ciencias','Sociales','Matematicas');

select * from materias;

DELETE FROM estudiantes;
DELETE FROM materias;
DELETE FROM notas;
DELETE FROM notas_individuales;

DBCC CHECKIDENT ('estudiantes', RESEED, 0);
DBCC CHECKIDENT ('materias', RESEED, 0);
DBCC CHECKIDENT ('notas', RESEED, 0);
DBCC CHECKIDENT ('notas_individuales', RESEED, 0);
