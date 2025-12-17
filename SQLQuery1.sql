CREATE TABLE Carreras(
Id INT PRIMARY KEY,
Nombre varchar (50) NOT NULL,
DuracionAnios INT NOT NULL
);

CREATE TABLE Students(
Id INT PRIMARY KEY,
Nombre VARCHAR (40) NOT NULL,
Edad INT NOT NULL,
Email VARCHAR (50) NOT NULL,
CarrerasId INT NOT NULL,
CONSTRAINT FK_Students_Carreras
FOREIGN KEY (CarrerasId) REFERENCES Carreras(Id)
);

INSERT INTO Carreras (Id, Nombre, DuracionAnios)
VALUES
(1, 'Desarrollo de Software', 2),
(2, 'Multimedia', 4),
(3, 'Desarrollo de Video Juegos', 3),
(4, 'Cyber Security', 2),
(5, 'Mecatronica', 3);

INSERT INTO Students (Id, Nombre, Edad, Email, CarrerasId)
VALUES
(1, 'Rolando', 21,'ronal@gmail.com', 1),
(2, 'Bryan', 26,'Bryan@gmail.com', 2),
(3, 'Jack', 22,'Jack@gmail.com', 3),
(4, 'Victor', 18,'Victor@gmail.com', 4),
(5, 'Leo', 22,'Leo@gmail.com', 5);


INSERT INTO Carreras (Id, Nombre, DuracionAnios)
VALUES (6, 'Data Science', 4);

INSERT INTO Students (Id, Nombre, Edad, Email, CarrerasId)
VALUES
(6, 'George', 29,'George@gmail.com', 5);

UPDATE Students SET CarrerasId = 6 WHERE Id = 6;

SELECT 
    s.Nombre,
    s.Edad,
    c.Nombre AS Carrera
FROM Students s
JOIN Carreras c ON s.CarrerasId = c.Id
WHERE s.Edad > 21;

SELECT * FROM Carreras;

SELECT * FROM Students;
