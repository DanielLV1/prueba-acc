# pruebas automatizadas api platzi fake store

este repositorio contiene las pruebas de backend para la api de platzi fake store usando karate y gradle

## como correr las pruebas

ejecutar en consola el siguiente comando
`.\gradlew.bat test`

luego de ejecutar las pruebas se genera un reporte detallado estilo cucumber que era uno de los requisitos y se encuentra en la siguiente ruta
`build/cucumber-html-reports/overview-features.html`

## herramientas utilizadas

- karate framework 1.4.1 para hacer las peticiones y validaciones
- gradle para manejar dependencias y ejecutar los test
- junit 5 
- java 17

## estructura del proyecto

- `src/test/java/runners`: aqui se encuentra la clase TestParallel de java para ejecutar todas las pruebas juntas
- `src/test/resources/features`: archivos de karate separados por los servicios
- `src/test/resources/schemas`: esquemas json para validar que la api responda con la estructura correcta
- `src/test/resources/data`: datos de prueba en caso de ser necesarios

## requerimientos vs implementacion

Se solicitaban minimo 5 escenarios por cada servicio (productos categorias usuarios y filtros) incluyendo al menos una prueba negativa y validar codigos como 200 400 y 500
para asegurar la calidad se implemento mas del minimo y en el reporte se evidencian 38 casos de prueba en total

se cubrio lo siguiente
- productos con 10 escenarios (get post put delete y errores)
- categorias con 9 escenarios (get post put delete y errores)
- usuarios con 10 escenarios (get post put delete y errores)
- filtros con 9 escenarios (por id precio nombre paginacion)

se implementaron mas escenarios ya que en pruebas reales no solo se revisa el camino feliz sino que tambien se prueba paginacion, envio de campos vacios y busqueda de datos que no existen validando todos los errores

## respuestas a las preguntas de la prueba

a. cuales fueron los principales desafios que enfrentaste al implementar las funcionalidades?
el principal desafio fue manejar las reglas ocultas de la api por ejemplo la api fallaba al enviar el mismo titulo o nombre de categoria porque generaba datos repetidos en la base y daba error de unique constraint asi que se soluciono agregando un timestamp a los nombres para que sean unicos siempre
tambien se observo que algunos servicios no dan error 400 cuando falta algo en la peticion sino que arrojan un error 500 del servidor asi que se adaptaron las pruebas para validar la respuesta real de la api

b. que tecnicas de pruebas se usaron y que enfoque se le dio a la automatizacion?
se utilizo un enfoque de pruebas de caja negra para apis rest combinando pruebas positivas o happy path y pruebas negativas probando el envio de datos vacios formatos invalidos y busqueda de ids que no existen ademas se uso un enfoque de data driven para separar los datos y esquemas de los scripts de prueba

c. como gestionaste la validacion de datos y la verificacion de la estructura json?
se gestiono creando archivos json con esquemas base usando los marcadores integrados de karate como #string o #number para asegurar que cada propiedad de la respuesta tenga el tipo de dato correcto ademas se validaron los datos devueltos contra los datos que se enviaron en los post y put

d. que aprendizajes obtuviste al desarrollar esta prueba tecnica y como aportan a tu crecimiento profesional?
se reforzo el conocimiento sobre como manejar apis que tienen comportamientos inesperados y la importancia de hacer scripts independientes que generen sus propios datos de prueba usando timestamps para no chocar con ejecuciones previas esto aporta mucho al crecimiento porque en proyectos reales las apis rara vez son perfectas y se debe saber como automatizarlas bien
