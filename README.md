# Sistema de Gestión Escolar - PWA_AD2026

Aplicación web académica para la administración de alumnos, registro de carreras y búsqueda de materias.

## Tecnologías
- ASP.NET Web Forms (VB.NET)
- SQL Server
- HTML/CSS/JS

## Capturas de Pantalla
![Pantalla de Inicio](docs/captura1.png)
![Registro de Alumnos](docs/captura2.png)

## Requisitos Previos
- Visual Studio 2022
- SQL Server

## Instalación
1. Clona el repositorio.
2. Ejecuta el script `Database/db_script.sql` en tu instancia de SQL Server para crear la base de datos.
3. Duplica el archivo `web.config.example` y renómbralo a `web.config`.
4. Abre `web.config` y actualiza la cadena de conexión con tus credenciales locales de SQL Server.
5. Abre la solución `.slnx` en Visual Studio y ejecuta el proyecto (F5).