# Sistema experto difuso para el control de un horno de galletas

Este ejercicio utiliza FuzzyCLIPS para estimar la temperatura del horno a partir del índice cromático de una galleta.

## Contenido del repositorio

| Archivo | Contenido |
|---|---|
| `base_conocimiento.clp` | Plantillas difusas, conjuntos de entrada y salida y reglas del sistema experto |
| `base_hechos.clp` | Hechos iniciales del ejercicio: índice cromático igual a 6 |
| `Sistema_experto_galletas_calculos.ipynb` | Cálculos, gráficas y comparación de los métodos de desdifusificación |
| `calculos_manuales_1.jpg` | Cálculos realizados manualmente |
| `calculos_manuales_2.jpg` | Cálculos realizados manualmente |
| `ejecucion_fuzzyclips.png` | Captura de la ejecución completa en FuzzyCLIPS |

## Requisitos

- Tener instalado FuzzyCLIPS para Windows.
- Conservar los archivos necesarios en una misma carpeta.
- Utilizar los nombres de archivo tal y como aparecen en este repositorio.

## Ejecutar el sistema en FuzzyCLIPS

### Opción 1: desde la interfaz gráfica

1. Abra FuzzyCLIPS.
2. Seleccione **File > Load** o **Load Constructs**.
3. Cargue primero `base_conocimiento.clp`.
4. Cargue después `base_hechos.clp`.
5. Use **Execution > Reset** o pulse el botón correspondiente para reiniciar el entorno.
6. Use **Execution > Run** o escriba `run` en la consola.
7. Utilice los comandos o opciones de la interfaz para consultar los hechos y realizar la desdifusificación.

La carga debe hacerse en ese orden: primero se definen las plantillas y las reglas, y después se cargan los hechos.

### Opción 2: desde la consola de FuzzyCLIPS

1. Abra una terminal o el símbolo del sistema.
2. Sitúese en la carpeta del proyecto. Por ejemplo:

   ```bat
   cd "C:\ruta\al\repositorio\sistema-experto-galletas-fuzzy-clips"
   ```

3. Abra FuzzyCLIPS.
4. En la consola, si FuzzyCLIPS no se encuentra ya en la carpeta del proyecto, cargue los archivos indicando una ruta válida.

Para cargar una ruta relativa desde FuzzyCLIPS:

```clips
(load "base_conocimiento.clp")
(load "base_hechos.clp")
(reset)
(run)
```

Si FuzzyCLIPS no reconoce las rutas relativas, cargue los archivos con rutas absolutas. En Windows puede ser necesario duplicar las barras invertidas:

```clips
(load "C:\\ruta\\al\\repositorio\\base_conocimiento.clp")
(load "C:\\ruta\\al\\repositorio\\base_hechos.clp")
(reset)
(run)
```

Para comprobar el estado del sistema:

```clips
(facts)
(agenda)
```

### Ejecución mostrada en la imagen

La captura [`ejecucion_fuzzyclips.png`](ejecucion_fuzzyclips.png) muestra la ejecución completa con los siguientes comandos:

```clips
(load "base_conocimiento.clp")
(load "base_hechos.clp")
(reset)
(run)
(facts)
(maximum-defuzzify 4)
(moment-defuzzify 4)
```

![Ejecución del sistema en FuzzyCLIPS](ejecucion_fuzzyclips.png)

En la consola se cargan los dos archivos, se reinicializa el entorno y se ejecutan las reglas. El comando `(facts)` muestra los dos hechos creados:

- El hecho `f-1` contiene el índice cromático introducido.
- El hecho `f-4` contiene el conjunto difuso de salida `temperatura`.

La desdifusificación se obtiene a partir del número del hecho difuso de salida mostrado por `(facts)`. En la captura, el hecho de temperatura es `f-4`:

- `(maximum-defuzzify 4)` devuelve `230.0`, correspondiente a la media de los máximos.
- `(moment-defuzzify 4)` devuelve `207.108343537415`, correspondiente al centro de gravedad o centroide.

El último argumento de ambos comandos debe coincidir con el identificador del hecho difuso `temperatura`. Si el entorno ha generado otro número de hecho, sustitúyalo antes de ejecutar la desdifusificación.

## Método de desdifusificación

El ejercicio presenta dos resultados:

- **Media de los máximos (MOM):** utiliza el valor medio de todas las temperaturas que alcanzan la pertenencia máxima. Para el caso incluido en el cuaderno, el resultado calculado es **230 °C**.
- **Centro de gravedad o centroide:** calcula la posición del centro del área de la función agregada. La ejecución mostrada en FuzzyCLIPS devuelve aproximadamente **207,108 °C**; el cuaderno calcula con una discretización distinta y muestra **206,25 °C**.

En FuzzyCLIPS:

1. Compruebe que la ejecución ha creado un hecho difuso de salida `temperatura`.
2. Ejecute `(facts)` y localice el identificador del hecho difuso de salida.
3. Para **media de los máximos**, use `(maximum-defuzzify <n>)`, sustituyendo `<n>` por el identificador del hecho.
4. Para **centro de gravedad**, use `(moment-defuzzify <n>)` con el mismo identificador.

En la ejecución de ejemplo, el hecho de salida es `4`, por lo que los comandos son:

```clips
(maximum-defuzzify 4)
(moment-defuzzify 4)
```

## Interpretación del ejemplo

El hecho inicial indica un índice cromático de valor 6:

- Las galletas tienen pertenencia al conjunto poco hecho.
- Las galletas tienen pertenencia máxima al conjunto medio hecho.
- La regla asociada a medio hecho produce una temperatura alta.

Los cálculos detallados se encuentran en `Sistema_experto_galletas_calculos.ipynb`.

## Solución de problemas

### FuzzyCLIPS no encuentra el archivo

- Compruebe que está escribiendo correctamente el nombre del archivo.
- Cargue el archivo desde la carpeta del proyecto.
- Si utiliza la consola, pruebe una ruta absoluta.

### Las reglas no se activan

Ejecute los pasos en este orden:

```clips
(clear)
(load "base_conocimiento.clp")
(load "base_hechos.clp")
(reset)
(run)
```

`(clear)` elimina únicamente el contenido cargado anteriormente en la sesión actual y permite comenzar desde un estado limpio.

### Aparece un error al cargar los archivos

- Reemplace posibles comillas curvas por comillas rectas.
- Utilice rutas sin caracteres especiales si el problema persiste.
- Compruebe que los archivos no estén abiertos o bloqueados por otro programa.
