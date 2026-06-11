# Base de Datos — NexShop Group S.A.

**Autor:** José Ángel Murillo  




## Descripción

Este proyecto consiste en el análisis, diseño e implementación de la base de datos de NexShop, una empresa de venta al por menor que tiene una tienda online y tres tiendas físicas en Valencia, Madrid y Barcelona. El objetivo es modelar todas sus operaciones: clientes, pedidos, productos, stock, empleados, proveedores y fidelización.

---

## Estructura del repositorio

```
mi-proyecto-nexshop/
  |-- README.md
  |-- docs/
  |     |-- memoria.pdf           <- Análisis, entidades y preguntas de reflexión
  |     |-- diagrama_er.png       <- Diagrama Entidad-Relación completo
  |     |-- modelo_relacional.pdf <- Modelo relacional con PKs, FKs y relaciones N:M
  |-- sql/
  |     |-- schema.sql            <- CREATE TABLE con restricciones y claves
  |     |-- datos.sql             <- INSERT con datos de prueba realistas
  |-- consultas/
        |-- consultas.sql         <- 14 consultas MySQL comentadas
```



## Cómo crear la base de datos

1. Abrimos **XAMPP** y pulsamos **Start** en Apache y MySQL.
2. Entramos a `http://localhost/phpmyadmin` desde el navegador.
3. En el menú de la izquierda pulsamos **Nueva**, escribimos `nexshop` y seleccionamos `utf8mb4_spanish_ci` y pulsamos **Crear**.
4. Dentro de la base de datos `nexshop` creamos las tablas una a una desde la pestaña **SQL**. Por ejemplo, para crear la tabla de clientes:

```sql
CREATE TABLE Clientes (
    ID_Cliente      INT          NOT NULL AUTO_INCREMENT,
    Nombre          VARCHAR(60)  NOT NULL,
    Apellidos       VARCHAR(100) NOT NULL,
    Email           VARCHAR(120) NOT NULL,
    Contrasena      VARCHAR(255) NOT NULL,
    Fec_Nacimiento  DATE,
    PRIMARY KEY (ID_Cliente),
    UNIQUE KEY uq_email_cliente (Email)
);
```

5. Repetimos el proceso para cada tabla, con cuidado por que el orden importa: hay que crear primero las tablas que no dependen de otras, como `Sedes` antes que la de `Empleados`.
6. Una vez creadas todas las tablas añadimos los datos desde la misma pestaña **SQL** con sentencias INSERT. Por ejemplo:

```sql
INSERT INTO Clientes (Nombre, Apellidos, Email, Contrasena, Fec_Nacimiento)
VALUES ('Alejandro', 'García López', 'agarcia@email.com', 'hash1', '1990-05-12');
```



## Cómo ejecutar las consultas

1. Con la base de datos `nexshop` seleccionada en phpMyAdmin, vamos a la pestaña **SQL**.
2. Abrimos el archivo `consultas/consultas.sql` y copiamos la consulta que queramos probar y la pegamos en el cuadro de texto.
3. Pulsamos **Continuar** para ejecutarla.



## Diagrama ER

El diagrama completo se encuentra en `docs/diagrama_er.png`, dividido en 8 bloques temáticos para que sea más facil su lectura.
