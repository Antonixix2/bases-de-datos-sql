# 🗄️ Bases de Datos — SQL Server (T-SQL)

Mis prácticas del módulo **Bases de Datos** de 1º DAW, hechas con **SQL Server / T-SQL**: diseño de tablas, consultas, procedimientos almacenados, cursores y triggers.

## ⭐ Proyecto destacado: Base de datos espacial (`pascua/`)

Base de datos de un programa espacial con **12 tablas**: astronautas, científicos, empleados, misiones, naves, planetas, experimentos y registro de participantes.

| Archivo | Contenido |
|---|---|
| `scriptpascuaespacialesquemaydatos.sql` | Esquema completo + datos de ejemplo |
| `scriptpascuaespacialesquemaydatostriggerstrue.sql` | Igual que el anterior, incluyendo los triggers |
| `triggers/` | 7 triggers |
| `procedures/` | 4 procedimientos almacenados |

## 🎨 ArtVault (`artvault.sql`)

Base de datos para una plataforma online de exposiciones de arte digital: usuarios y comisarios, exposiciones, clubes, ciudades, inscripciones y reseñas.

## 📂 Resto de prácticas

| Carpeta | Tema |
|---|---|
| `RA2creartablas/RA5/` | Creación de tablas e inserción de datos (Amadeus Library, Gym, Pet Adoption, Rental Service...) |
| `Insert into/` | `INSERT`, `UPDATE` y transacciones |
| `RA3 queries y subqueries y joins/` | Consultas, `JOIN`s y subconsultas (AMX, Lucentum, Megasur, University, Students...) |
| `RA3 .../mock/` | Simulacros de examen de práctica (Doctor Who, Superhero, Victoria Hospital...) |
| `procedures.sql` | Procedimientos almacenados |
| `cursors/` | Cursores, incluido el caso TitanHardware |
| `triggers/` | Ejercicios de triggers |

## ▶️ Cómo usarlo

1. Abre **SQL Server Management Studio** (SSMS) o Azure Data Studio.
2. Ejecuta primero el script del esquema (por ejemplo `pascua/scriptpascuaespacialesquemaydatos.sql`), que crea las tablas y mete los datos.
3. Después ejecuta los procedures, triggers o consultas que quieras probar.

> Los datos de las tablas (nombres, DNIs, teléfonos) son inventados, de los enunciados de los ejercicios.

## 🛠️ Tecnologías

SQL Server · T-SQL · Stored Procedures · Cursores · Triggers · Transacciones
