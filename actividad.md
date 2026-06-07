## Paso 2: Analizar los errores de diseño

### Preguntas para el aprendiz:

#### 1. ¿Qué datos se repiten?
El nombre del cliente (Ana Torres), su correo, su ciudad y el vendedor Carlos.

#### 2. ¿Qué columna tiene varios valores en una sola celda?
La columna productos, lo que rompe la regla de atomicidad (valores únicos por celda).

#### 3. ¿Qué pasa si un cliente cambia de correo?
Se genera una anomalía de actualización: habría que modificar múltiples filas manualmente, lo que puede causar inconsistencias.

#### 4. ¿Qué pasa si se elimina la única venta de un cliente?
Se genera una anomalía de eliminación: se borran por completo los datos históricos del cliente.

#### 5. ¿Se puede registrar un producto sin venta?
No, porque la tabla depende de que exista un ID de venta para almacenar registros.

#### 6. ¿Se puede registrar un vendedor sin venta?
No, no se pueden añadir datos de nuevos vendedores si no tienen transacciones asociadas.

#### 7. ¿Qué entidades reales aparecen en la tabla?
Cliente, Producto, Vendedor, Venta y Detalle de venta.



### Paso 4: Tabla de Dependencias Funcionales

A partir de la Primera Forma Normal (1FN), las dependencias quedan así:


| Atributo | Depende de | Tipo de Dependencia | Explicación |
| :--- | :--- | :--- | :--- |
| cliente | id_venta | Parcial | El cliente se identifica con el ID de la venta, pero hace que su nombre se repita. |
| correo | cliente | Transitiva | El correo depende directamente del cliente, no de la venta. |
| ciudad_cliente | cliente | Transitiva | La ciudad está amarrada al cliente, no a la venta. |
| vendedor | id_venta | Parcial | El vendedor está asignado a la factura o ID de la venta en general. |
| cantidad | id_venta + producto | Completa | Para saber cuántas unidades se vendieron, se necesita combinar la venta y el producto. |
