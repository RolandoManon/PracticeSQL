# Practice SQL

## 💡 Descripción
Este repositorio contiene mis prácticas de SQL para aprender diseño y consultas con tablas relacionadas, JOINs, FOREIGN KEY y operaciones CRUD. Es parte de mi portafolio para demostrar habilidades en bases de datos relacionales.

## 🛠️ Tecnologías
- Microsoft SQL Server
- SQL

## 📁 Contenido
- `SQLQuery1.sql`: Script con ejercicios de creación de tablas, inserción de datos y queries.

## 🚀 Cómo usar
1. Clonar el repositorio
2. Importar o ejecutar el script `SQLQuery1.sql` en tu SQL Server
3. Probar las consultas

## 📌 Ejemplos de consultas
```sql
SELECT s.Nombre, s.Edad, c.Nombre AS Carrera
FROM Estudiantes s
JOIN Carreras c ON s.CarreraId = c.Id;
