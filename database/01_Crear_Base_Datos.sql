/*
    Proyecto: Nexo Andino Tecnologia
    Script: crear la base de datos inicial.
    Ejecutar en SSMS conectado a la instancia donde se instalara el proyecto.
*/

IF DB_ID(N'NexoAndinoDB') IS NULL
BEGIN
    EXEC (N'CREATE DATABASE [NexoAndinoDB]');
END;
GO

USE [NexoAndinoDB];
GO
