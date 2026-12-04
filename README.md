# Gestion de Alquiler de Vehiculos, Contratos y Siniestros en SQL (3FN)

Este repositorio contiene el script **SQL (DDL y DML)** elaborado a partir del proceso de normalizacion (0FN, 1FN, 2FN y 3FN) aplicado a un sistema de alquiler de autos que administra sucursales, vehiculos, clientes, contratos de alquiler y siniestros asociados.

## En Que Consiste el Trabajo

El trabajo consiste en transformar el modelo de datos desnormalizado en un esquema relacional en **Tercera Forma Normal (3FN)** e implementarlo en SQL para definir la estructura y manipular los registros del sistema:

- **Definicion de estructura (DDL):** Creacion de la base de datos `alquiler_vehiculos_3fn` y de sus 5 tablas (`Sucursales`, `Vehiculos`, `Clientes`, `Contratos_Alquiler` y `Siniestros`), estableciendo claves primarias (`PK`), claves foraneas (`FK`), restricciones `UNIQUE` y `NOT NULL`, y reglas `ON UPDATE` y `ON DELETE` para resguardar la integridad referencial.
- **Carga de registros (INSERT):** Insercion de datos iniciales respetando el orden de dependencia entre tablas y las relaciones entre sucursales de retiro y devolucion, unidades vehiculares, clientes, contratos vigentes o finalizados y reportes de siniestros.
- **Consultas, filtros y ordenamientos (`SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`):** Recuperacion de registros con seleccion de columnas, alias (`AS`), valores unicos (`DISTINCT`), condiciones lógicas (`AND`), busqueda por patrones (`LIKE`), comprobacion de nulos (`IS NULL`) y ordenamiento ascendente (`ASC`) y descendente (`DESC`).
- **Actualizacion y eliminacion de datos (`UPDATE`, `DELETE`):** Modificacion controlada de fechas reales de devolucion y kilometrajes de vehiculos, y eliminacion puntual de registros en `Siniestros` manteniendo la coherencia del modelo.

## Objetivo del Repositorio

Servir como respaldo y guia practica de implementacion SQL y manipulacion de datos sobre un modelo relacional normalizado en 3FN listo para ejecutarse y verificarse en un motor SQL.
```[cite: 11]
